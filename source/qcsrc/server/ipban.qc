#include "ipban.qh"

#include <common/constants.qh>
#include <common/stats.qh>
#include <common/util.qh>
#include <common/weapons/_all.qh>
#include <server/command/banning.qh>
#include <server/main.qh>

const float BAN_MAX = 256;
float ban_loaded;
string ban_ip[BAN_MAX];
float ban_expire[BAN_MAX];
float ban_count;

string ban_ip1;
string ban_ip2;
string ban_ip3;
string ban_ip4;
string ban_idfp;

void Ban_SaveBans()
{
	string out;
	float i;

	if(!ban_loaded)
		return;

	// version of list
	out = "1";
	for(i = 0; i < ban_count; ++i)
	{
		if(time > ban_expire[i])
			continue;
		out = strcat(out, " ", ban_ip[i]);
		out = strcat(out, " ", ftos(ban_expire[i] - time));
	}
	if(strlen(out) <= 1) // no real entries
		cvar_set("g_banned_list", "");
	else
		cvar_set("g_banned_list", out);
}

float Ban_Delete(float i)
{
	if(i < 0)
		return false;
	if(i >= ban_count)
		return false;
	if(ban_expire[i] == 0)
		return false;
	if(ban_expire[i] > 0)
	{
		
		strunzone(ban_ip[i]);
	}
	ban_expire[i] = 0;
	ban_ip[i] = "";
	Ban_SaveBans();
	return true;
}

void Ban_LoadBans()
{
	float i, n;
	for(i = 0; i < ban_count; ++i)
		Ban_Delete(i);
	ban_count = 0;
	ban_loaded = true;
	n = tokenize_console(autocvar_g_banned_list);
	if(stof(argv(0)) == 1)
	{
		ban_count = (n - 1) / 2;
		for(i = 0; i < ban_count; ++i)
		{
			ban_ip[i] = strzone(argv(2*i+1));
			ban_expire[i] = time + stof(argv(2*i+2));
		}
	}


}

void Ban_View()
{
	float i, n;
	string msg;

	LOG_INFO("^2Listing all existing active bans:");

	n = 0;
	for(i = 0; i < ban_count; ++i)
	{
		if(time > ban_expire[i])
			continue;

		++n; // total number of existing bans

		msg = strcat("#", ftos(i), ": ");
		msg = strcat(msg, ban_ip[i], " is still banned for ");
		msg = strcat(msg, ftos(ban_expire[i] - time), " seconds");

		LOG_INFO("  ", msg);
	}

	LOG_INFO("^2Done listing all active (", ftos(n), ") bans.");
}

float Ban_GetClientIP(entity client)
{
	// we can't use tokenizing here, as this is called during ban list parsing
	float i1, i2, i3, i4;
	string s;

	if(client.crypto_idfp_signed)
		ban_idfp = client.crypto_idfp;
	else
		ban_idfp = string_null;

	s = client.netaddress;

	i1 = strstrofs(s, ".", 0);
	if(i1 < 0)
		goto ipv6;
	i2 = strstrofs(s, ".", i1 + 1);
	if(i2 < 0)
		return false;
	i3 = strstrofs(s, ".", i2 + 1);
	if(i3 < 0)
		return false;
	i4 = strstrofs(s, ".", i3 + 1);
	if(i4 >= 0)
		s = substring(s, 0, i4);

	ban_ip1 = substring(s, 0, i1); // 8
	ban_ip2 = substring(s, 0, i2); // 16
	ban_ip3 = substring(s, 0, i3); // 24
	ban_ip4 = strcat1(s); // 32
	return true;

LABEL(ipv6)
	i1 = strstrofs(s, ":", 0);
	if(i1 < 0)
		return false;
	i1 = strstrofs(s, ":", i1 + 1);
	if(i1 < 0)
		return false;
	i2 = strstrofs(s, ":", i1 + 1);
	if(i2 < 0)
		return false;
	i3 = strstrofs(s, ":", i2 + 1);
	if(i3 < 0)
		return false;

	ban_ip1 = strcat(substring(s, 0, i1), "::/32"); // 32
	ban_ip2 = strcat(substring(s, 0, i2), "::/48"); // 48
	ban_ip4 = strcat(substring(s, 0, i3), "::/64"); // 64

	if(i3 - i2 > 3) // means there is more than 2 digits and a : in the range
		ban_ip3 = strcat(substring(s, 0, i2), ":", substring(s, i2 + 1, i3 - i2 - 3), "00::/56");
	else
		ban_ip3 = strcat(substring(s, 0, i2), ":0::/56");

	return true;
}

float Ban_IsClientBanned(entity client, float idx)
{
	float i, b, e, ipbanned;
	if(!ban_loaded)
		Ban_LoadBans();
	if(!Ban_GetClientIP(client))
		return false;
	if(idx < 0)
	{
		b = 0;
		e = ban_count;
	}
	else
	{
		b = idx;
		e = idx + 1;
	}
	ipbanned = false;
	for(i = b; i < e; ++i)
	{
		string s;
		if(time > ban_expire[i])
			continue;
		s = ban_ip[i];
		if(ban_ip1 == s) ipbanned = true;
		if(ban_ip2 == s) ipbanned = true;
		if(ban_ip3 == s) ipbanned = true;
		if(ban_ip4 == s) ipbanned = true;
		if(ban_idfp == s) return true;
	}
	if(ipbanned)
	{
		if(!autocvar_g_banned_list_idmode)
			return true;
		if (!ban_idfp)
			return true;
	}
	return false;
}

bool Ban_MaybeEnforceBan(entity client)
{
	if (Ban_IsClientBanned(client, -1))
	{
		if (!client.crypto_idfp)
			LOG_INFOF("^1NOTE:^7 banned client %s just tried to enter\n",
				client.netaddress);
		else
			LOG_INFOF("^1NOTE:^7 banned client %s (%s) just tried to enter\n",
				client.netaddress, client.crypto_idfp);

		if(autocvar_g_ban_telluser)
			sprint(client, "You are banned from this server.\n");
		dropclient(client);
		return true;
	}
	return false;
}

.bool ban_checked;
bool Ban_MaybeEnforceBanOnce(entity client)
{
	if (client.ban_checked) return false;
	client.ban_checked = true;
	return Ban_MaybeEnforceBan(client);
}

string Ban_Enforce(float j, string reason)
{
	string s;

	// Enforce our new ban
	s = "";
	FOREACH_CLIENTSLOT(IS_REAL_CLIENT(it),
	{
		if(Ban_IsClientBanned(it, j))
		{
			if(reason != "")
			{
				if(s == "")
					reason = strcat(reason, ": affects ");
				else
					reason = strcat(reason, ", ");
				reason = strcat(reason, it.netname);
			}
			s = strcat(s, "^1NOTE:^7 banned client ", it.netname, "^7 has to go\n");
			dropclient(it);
		}
	});
	bprint(s);

	return reason;
}

float Ban_Insert(string ip, float bantime, string reason, float dosync)
{
	float i;
	float j;
	float bestscore;

	// already banned?
	for(i = 0; i < ban_count; ++i)
		if(ban_ip[i] == ip)
		{
			// prolong the ban
			if(time + bantime > ban_expire[i])
			{
				ban_expire[i] = time + bantime;
				LOG_TRACE(ip, "'s ban has been prolonged to ", ftos(bantime), " seconds from now");
			}
			else
				LOG_TRACE(ip, "'s ban is still active until ", ftos(ban_expire[i] - time), " seconds from now");

			// and enforce
			reason = Ban_Enforce(i, reason);

			// and abort
			

			return false;
		}

	// do we have a free slot?
	for(i = 0; i < ban_count; ++i)
		if(time > ban_expire[i])
			break;
	// no free slot? Then look for the one who would get unbanned next
	if(i >= BAN_MAX)
	{
		i = 0;
		bestscore = ban_expire[i];
		for(j = 1; j < ban_count; ++j)
		{
			if(ban_expire[j] < bestscore)
			{
				i = j;
				bestscore = ban_expire[i];
			}
		}
	}
	// if we replace someone, will we be banned longer than them (so long-term
	// bans never get overridden by short-term bans)
	if(i < ban_count)
	if(ban_expire[i] > time + bantime)
	{
		LOG_INFO(ip, " could not get banned due to no free ban slot");
		return false;
	}
	// okay, insert our new victim as i
	Ban_Delete(i);
	LOG_TRACE(ip, " has been banned for ", ftos(bantime), " seconds");
	ban_expire[i] = time + bantime;
	ban_ip[i] = strzone(ip);
	ban_count = max(ban_count, i + 1);

	Ban_SaveBans();

	reason = Ban_Enforce(i, reason);

	// and abort
	

	return true;
}

void Ban_KickBanClient(entity client, float bantime, float masksize, string reason)
{
	string ip, id;
	if(!Ban_GetClientIP(client))
	{
		sprint(client, strcat("Kickbanned: ", reason, "\n"));
		dropclient(client);
		return;
	}

	// who to ban?
	switch(masksize)
	{
		case 1:
			ip = strcat1(ban_ip1);
			break;
		case 2:
			ip = strcat1(ban_ip2);
			break;
		case 3:
			ip = strcat1(ban_ip3);
			break;
		case 4:
		default:
			ip = strcat1(ban_ip4);
			break;
	}
	if(ban_idfp)
		id = strcat1(ban_idfp);
	else
		id = string_null;

	Ban_Insert(ip, bantime, reason, 1);
	if(id)
		Ban_Insert(id, bantime, reason, 1);
	/*
	 * not needed, as we enforce the ban in Ban_Insert anyway
	// and kick him
	sprint(client, strcat("Kickbanned: ", reason, "\n"));
	dropclient(client);
	 */
}
