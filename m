Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1106660A6F64
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HpxucgMk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77FEE10E3FA;
	Sun,  6 Dec 2026 23:05:15 +0000 (UTC)
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com
 [209.85.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2A8310E3FA
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 23:05:08 +0000 (UTC)
Received: by mail-ed1-f53.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso2801630a12.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 15:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bairaktaris.de; s=google; t=1796598307; x=1797203107;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NNB6v0HEVWLkPx+Y3AzZ6Z9YEEafmPtd1O6R698E/Wo=;
 b=HpxucgMkln9ENT/1evJjgh3SP6eaKfSt91Ae4AvGtB3KPz/LrgXB20+iJBjeceaCiN
 gUIUWJ7k9hWNNeJDhMSZKqpTu9YZn8l10cS3UiMzbild2sUU4FzHL6iNguJ7xRnZLlnT
 4b9dR1nqpiGbVsbp3KCJW/7e5K5oRTvZT7YWnr/OXGF9xHNPu4tfgG8YTUmsDzkvGsgK
 hEBncKWED1nydcr+CRV++7NqYia7B8KTuy18eZ44iuQRCw08x2K3n+a1/6jdPlrJHaKB
 2bb0cgLIFojKHtzDiLYBVAakB3WIGWr+cPLxKhDE77tmA1OdrjW8FPITvsqHcYjKAWx+
 UiOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796598307; x=1797203107;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NNB6v0HEVWLkPx+Y3AzZ6Z9YEEafmPtd1O6R698E/Wo=;
 b=B0AfD5guBqU17Y5lK7GviyZuISXkOCped6TI5Ixl40Pb/WEPDLk6zIDZuIV0VHIGY2
 dhX+Wa3DiETzKGmzHF0/H70wOitaUymOcG/feCH4sEUstP9PtbnZ708AKId/3VUt/KzD
 ezzZGQQU6MdukK3wWAQbiffQwAS4oQ5LoJNs6UVtnsgRrXgwVGagnIspdYnKjSBrO165
 stmki4TF+u+aYbP7XddRWz9vxvAgC6kLweu/+1PVxMy/0Nc1xfabgV0caL9/RBIZ2iBW
 sRZ8P4Yn8HlibWynelB1Zc4JQzShziN+CQBSkNlvxOJfso9MVNdXa0CwNWYJ/EhcpPpa
 A25Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGTShWlpwXHViibt61mTeWlYdOb1Pn5goUQ7SJExjj/lVqDqzEcme2SiOWY3B7P5i+kTWCzmJfgEPo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjo+ssoP8PZ51U0292cv1r742AnpjNh+b31hv/WIUALPccbFkz
 Yj4TkBB/R5U6xdN+VSi4X2lsT3s7ZE9XoH9/oyiNhMj8cDEvQtaNh86df/HFa3iSzw==
X-Gm-Gg: AZFdTZdtheT6Yu3xnHQwIQlo2IHa6fQSdDxIpThF8UUlDimMt02C+bxgDEFR0RVdeSB
 eYXSbsLfgIoE1q3ebUFgeMHeCoALFGUREFZ/6zwzql9Ri3yPSMHzRDtAtcLHu301WxHh3/7xQc7
 vLvc5lxRCDuPjZEaep++1XEsI3uXbPXz14+9yoeU47NpSNcSkkf2PIZ8NN8bLFwVmmnuK+KV3IR
 1o5+ce02sl6jUFIAhJ1l1TpXFA2wnsE7cf5ct5ntsbAJ6y+VdmiOWB8H6e9aDTkCb4Cc2mssZE6
 Q23ZWsKuU6JRYkovNUB3EC2yN5W44DgEXXbWPemroZgMijFJUA4Gr/y00nAOWVjR1SfYpeWwFxp
 GjuCZjXU2fEf1j3Hc3PpLPlLkB10NBs1rJUWK9IBI5U0wscBzNAhtRcnNE9vu3ZJXuh9G/IyqGD
 MJTxoVPDC9RWSRdVMHie4QtdLnHif9X6e83ey98fplybplQf6lk5Vd17+5Hx2KT8W+Q5BrVQ0kS
 zoMmWcW8eK+hFD3Fv9ow9Lp2w9uOmQ8vsEur0+BGChO8q426G0eS/zE71xSdsq1YkFqr036gTM0
 IFaoi8IcOW8mMq8lzyxNAdV3l70eU+7qyd3h1h9WDqze/EhKtTR9E/vDn8J0rJG2mk5LUAqDtEM
 nKj8RX7NzgCwMJlNBbWpD8G5NP0ljZ0JZh0D+BxgYQMlYLVXbY86CX2WGr11JR68P9VQSHEgfxd
 bzBcI6p+AA8rRmhZ/bcyCTqtpA9YeqXAtn85onNnqom9UUuqxZvuC1M6rWgU1a4cpnei5JVsBRG
 gVnRH+f/H5IzXEiAb81GvOJvdbnD8yvNbzLQ1m6t+kY5EuxAqwZSzEg3Ml8DupXM1LheHsjmRlh
 R/2nXAXPpUd0+G96fGdcDuJI91Jtr/tfoTgSVPA+ANQ=
X-Received: by 2002:a05:6402:5d4:b0:6bb:1309:f0b6 with SMTP id
 4fb4d7f45d1cf-6bcc04e5214mr4867328a12.1.1796598307098; 
 Sun, 06 Dec 2026 15:05:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de.
 [84.175.245.178]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbf9dec5sm2620414a12.8.2026.12.06.15.05.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 15:05:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Donald Hunter <donald.hunter@gmail.com>, Jiri Pirko <jiri@resnulli.us>,
 Daniel Zahka <daniel.zahka@gmail.com>, Riana Tauro <riana.tauro@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>,
 Raag Jadav <raag.jadav@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Willem de Bruijn <willemb@google.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH net-next] tools: ynl-gen: share the policy of ops that take
 the same attributes
Date: Mon,  7 Dec 2026 00:05:05 +0100
Message-ID: <20261206230505.628389-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With split policies every op gets a policy array of its own, sized up to
the highest attribute the op takes. Every devlink op accepts
DEVLINK_ATTR_INDEX, the third to last attribute of the set, so each of
the 71 devlink op policies is an array of at least 185 entries, and
net/devlink/netlink_gen.o carries 220 kB of read-only data, most of it
zeros.

Ops that take the same attributes of the same set, under the same config
condition, have byte-identical policies. Emit the policy once, for the
first such op, and point the other ops at it. Validation is unchanged:
each op still has its own maxattr and only the attributes it takes.

.rodata, x86_64:
  net/devlink/netlink_gen.o    220128 -> 123872
  net/psp/psp-nl-gen.o           1536 ->   1312
  net/shaper/shaper_nl_gen.o     1792 ->   1600
  net/core/netdev-genl-gen.o     2720 ->   2656
  drivers/gpu/drm/drm_ras_nl.o    832 ->    640

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while comparing kernel sizes between releases. Tested in QEMU:
tools/testing/selftests/drivers/net/netdevsim/devlink.sh passes on
net-next with this patch; ynl-regen.sh -f changes only the five files
here, and they build with W=1.

I used Claude (Anthropic) to help write these patches.

 drivers/gpu/drm/drm_ras_nl.c     |  16 +-
 net/core/netdev-genl-gen.c       |   9 +-
 net/devlink/netlink_gen.c        | 311 ++++---------------------------
 net/psp/psp-nl-gen.c             |  16 +-
 net/shaper/shaper_nl_gen.c       |   8 +-
 tools/net/ynl/pyynl/ynl_gen_c.py |  56 +++++-
 6 files changed, 86 insertions(+), 330 deletions(-)

diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
index c9f5e0ceb3b5f..c9414c946b13e 100644
--- a/drivers/gpu/drm/drm_ras_nl.c
+++ b/drivers/gpu/drm/drm_ras_nl.c
@@ -22,18 +22,6 @@ static const struct nla_policy drm_ras_get_error_counter_dump_nl_policy[DRM_RAS_
 	[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID] = { .type = NLA_U32, },
 };
 
-/* DRM_RAS_CMD_CLEAR_ERROR_COUNTER - do */
-static const struct nla_policy drm_ras_clear_error_counter_nl_policy[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID + 1] = {
-	[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID] = { .type = NLA_U32, },
-	[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID] = { .type = NLA_U32, },
-};
-
-/* DRM_RAS_CMD_GET_ERROR_THRESHOLD - do */
-static const struct nla_policy drm_ras_get_error_threshold_nl_policy[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID + 1] = {
-	[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID] = { .type = NLA_U32, },
-	[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID] = { .type = NLA_U32, },
-};
-
 /* DRM_RAS_CMD_SET_ERROR_THRESHOLD - do */
 static const struct nla_policy drm_ras_set_error_threshold_nl_policy[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_THRESHOLD + 1] = {
 	[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID] = { .type = NLA_U32, },
@@ -65,14 +53,14 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
 	{
 		.cmd		= DRM_RAS_CMD_CLEAR_ERROR_COUNTER,
 		.doit		= drm_ras_nl_clear_error_counter_doit,
-		.policy		= drm_ras_clear_error_counter_nl_policy,
+		.policy		= drm_ras_get_error_counter_do_nl_policy,
 		.maxattr	= DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
 	{
 		.cmd		= DRM_RAS_CMD_GET_ERROR_THRESHOLD,
 		.doit		= drm_ras_nl_get_error_threshold_doit,
-		.policy		= drm_ras_get_error_threshold_nl_policy,
+		.policy		= drm_ras_get_error_counter_do_nl_policy,
 		.maxattr	= DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
diff --git a/net/core/netdev-genl-gen.c b/net/core/netdev-genl-gen.c
index f83790341eae6..bcd65a93f7099 100644
--- a/net/core/netdev-genl-gen.c
+++ b/net/core/netdev-genl-gen.c
@@ -76,13 +76,6 @@ static const struct nla_policy netdev_page_pool_stats_get_do_nl_policy[NETDEV_A_
 };
 #endif /* CONFIG_PAGE_POOL_STATS */
 
-/* NETDEV_CMD_PAGE_POOL_STATS_GET - dump */
-#ifdef CONFIG_PAGE_POOL_STATS
-static const struct nla_policy netdev_page_pool_stats_get_dump_nl_policy[NETDEV_A_PAGE_POOL_STATS_INFO + 1] = {
-	[NETDEV_A_PAGE_POOL_STATS_INFO] = NLA_POLICY_NESTED(netdev_page_pool_info_nl_policy),
-};
-#endif /* CONFIG_PAGE_POOL_STATS */
-
 /* NETDEV_CMD_QUEUE_GET - do */
 static const struct nla_policy netdev_queue_get_do_nl_policy[NETDEV_A_QUEUE_TYPE + 1] = {
 	[NETDEV_A_QUEUE_IFINDEX] = NLA_POLICY_MIN(NLA_U32, 1),
@@ -182,7 +175,7 @@ static const struct genl_split_ops netdev_nl_ops[] = {
 	{
 		.cmd		= NETDEV_CMD_PAGE_POOL_STATS_GET,
 		.dumpit		= netdev_nl_page_pool_stats_get_dumpit,
-		.policy		= netdev_page_pool_stats_get_dump_nl_policy,
+		.policy		= netdev_page_pool_stats_get_do_nl_policy,
 		.maxattr	= NETDEV_A_PAGE_POOL_STATS_INFO,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index 9e1b4c081a7b3..cb161732e0fcd 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -83,13 +83,6 @@ static const struct nla_policy devlink_port_get_do_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_PORT_GET - dump */
-static const struct nla_policy devlink_port_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_PORT_SET - do */
 static const struct nla_policy devlink_port_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -112,14 +105,6 @@ static const struct nla_policy devlink_port_new_nl_policy[DEVLINK_ATTR_INDEX + 1
 	[DEVLINK_ATTR_PORT_CONTROLLER_NUMBER] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_PORT_DEL - do */
-static const struct nla_policy devlink_port_del_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
 /* DEVLINK_CMD_PORT_SPLIT - do */
 static const struct nla_policy devlink_port_split_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -129,14 +114,6 @@ static const struct nla_policy devlink_port_split_nl_policy[DEVLINK_ATTR_INDEX +
 	[DEVLINK_ATTR_PORT_SPLIT_COUNT] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_PORT_UNSPLIT - do */
-static const struct nla_policy devlink_port_unsplit_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
 /* DEVLINK_CMD_SB_GET - do */
 static const struct nla_policy devlink_sb_get_do_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -145,13 +122,6 @@ static const struct nla_policy devlink_sb_get_do_nl_policy[DEVLINK_ATTR_INDEX +
 	[DEVLINK_ATTR_SB_INDEX] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_SB_GET - dump */
-static const struct nla_policy devlink_sb_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_SB_POOL_GET - do */
 static const struct nla_policy devlink_sb_pool_get_do_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -161,13 +131,6 @@ static const struct nla_policy devlink_sb_pool_get_do_nl_policy[DEVLINK_ATTR_IND
 	[DEVLINK_ATTR_SB_POOL_INDEX] = { .type = NLA_U16, },
 };
 
-/* DEVLINK_CMD_SB_POOL_GET - dump */
-static const struct nla_policy devlink_sb_pool_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_SB_POOL_SET - do */
 static const struct nla_policy devlink_sb_pool_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -189,13 +152,6 @@ static const struct nla_policy devlink_sb_port_pool_get_do_nl_policy[DEVLINK_ATT
 	[DEVLINK_ATTR_SB_POOL_INDEX] = { .type = NLA_U16, },
 };
 
-/* DEVLINK_CMD_SB_PORT_POOL_GET - dump */
-static const struct nla_policy devlink_sb_port_pool_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_SB_PORT_POOL_SET - do */
 static const struct nla_policy devlink_sb_port_pool_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -218,13 +174,6 @@ static const struct nla_policy devlink_sb_tc_pool_bind_get_do_nl_policy[DEVLINK_
 	[DEVLINK_ATTR_SB_TC_INDEX] = { .type = NLA_U16, },
 };
 
-/* DEVLINK_CMD_SB_TC_POOL_BIND_GET - dump */
-static const struct nla_policy devlink_sb_tc_pool_bind_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_SB_TC_POOL_BIND_SET - do */
 static const struct nla_policy devlink_sb_tc_pool_bind_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -238,29 +187,6 @@ static const struct nla_policy devlink_sb_tc_pool_bind_set_nl_policy[DEVLINK_ATT
 	[DEVLINK_ATTR_SB_THRESHOLD] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_SB_OCC_SNAPSHOT - do */
-static const struct nla_policy devlink_sb_occ_snapshot_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_SB_INDEX] = { .type = NLA_U32, },
-};
-
-/* DEVLINK_CMD_SB_OCC_MAX_CLEAR - do */
-static const struct nla_policy devlink_sb_occ_max_clear_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_SB_INDEX] = { .type = NLA_U32, },
-};
-
-/* DEVLINK_CMD_ESWITCH_GET - do */
-static const struct nla_policy devlink_eswitch_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_ESWITCH_SET - do */
 static const struct nla_policy devlink_eswitch_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -279,21 +205,6 @@ static const struct nla_policy devlink_dpipe_table_get_nl_policy[DEVLINK_ATTR_IN
 	[DEVLINK_ATTR_DPIPE_TABLE_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_DPIPE_ENTRIES_GET - do */
-static const struct nla_policy devlink_dpipe_entries_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_DPIPE_TABLE_NAME] = { .type = NLA_NUL_STRING, },
-};
-
-/* DEVLINK_CMD_DPIPE_HEADERS_GET - do */
-static const struct nla_policy devlink_dpipe_headers_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_DPIPE_TABLE_COUNTERS_SET - do */
 static const struct nla_policy devlink_dpipe_table_counters_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -312,14 +223,6 @@ static const struct nla_policy devlink_resource_set_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_RESOURCE_SIZE] = { .type = NLA_U64, },
 };
 
-/* DEVLINK_CMD_RESOURCE_DUMP - do */
-static const struct nla_policy devlink_resource_dump_do_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
 /* DEVLINK_CMD_RESOURCE_DUMP - dump */
 static const struct nla_policy devlink_resource_dump_dump_nl_policy[DEVLINK_ATTR_RESOURCE_SCOPE_MASK + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -348,13 +251,6 @@ static const struct nla_policy devlink_param_get_do_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_PARAM_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_PARAM_GET - dump */
-static const struct nla_policy devlink_param_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_PARAM_SET - do */
 static const struct nla_policy devlink_param_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -375,13 +271,6 @@ static const struct nla_policy devlink_region_get_do_nl_policy[DEVLINK_ATTR_INDE
 	[DEVLINK_ATTR_REGION_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_REGION_GET - dump */
-static const struct nla_policy devlink_region_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_REGION_NEW - do */
 static const struct nla_policy devlink_region_new_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -392,16 +281,6 @@ static const struct nla_policy devlink_region_new_nl_policy[DEVLINK_ATTR_INDEX +
 	[DEVLINK_ATTR_REGION_SNAPSHOT_ID] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_REGION_DEL - do */
-static const struct nla_policy devlink_region_del_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_REGION_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_REGION_SNAPSHOT_ID] = { .type = NLA_U32, },
-};
-
 /* DEVLINK_CMD_REGION_READ - dump */
 static const struct nla_policy devlink_region_read_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -415,29 +294,6 @@ static const struct nla_policy devlink_region_read_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_REGION_CHUNK_LEN] = { .type = NLA_U64, },
 };
 
-/* DEVLINK_CMD_PORT_PARAM_GET - do */
-static const struct nla_policy devlink_port_param_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
-/* DEVLINK_CMD_PORT_PARAM_SET - do */
-static const struct nla_policy devlink_port_param_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
-/* DEVLINK_CMD_INFO_GET - do */
-static const struct nla_policy devlink_info_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_HEALTH_REPORTER_GET - do */
 static const struct nla_policy devlink_health_reporter_get_do_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -447,14 +303,6 @@ static const struct nla_policy devlink_health_reporter_get_do_nl_policy[DEVLINK_
 	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_HEALTH_REPORTER_GET - dump */
-static const struct nla_policy devlink_health_reporter_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
 /* DEVLINK_CMD_HEALTH_REPORTER_SET - do */
 static const struct nla_policy devlink_health_reporter_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -468,42 +316,6 @@ static const struct nla_policy devlink_health_reporter_set_nl_policy[DEVLINK_ATT
 	[DEVLINK_ATTR_HEALTH_REPORTER_BURST_PERIOD] = { .type = NLA_U64, },
 };
 
-/* DEVLINK_CMD_HEALTH_REPORTER_RECOVER - do */
-static const struct nla_policy devlink_health_reporter_recover_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
-};
-
-/* DEVLINK_CMD_HEALTH_REPORTER_DIAGNOSE - do */
-static const struct nla_policy devlink_health_reporter_diagnose_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
-};
-
-/* DEVLINK_CMD_HEALTH_REPORTER_DUMP_GET - dump */
-static const struct nla_policy devlink_health_reporter_dump_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
-};
-
-/* DEVLINK_CMD_HEALTH_REPORTER_DUMP_CLEAR - do */
-static const struct nla_policy devlink_health_reporter_dump_clear_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
-};
-
 /* DEVLINK_CMD_FLASH_UPDATE - do */
 static const struct nla_policy devlink_flash_update_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -522,13 +334,6 @@ static const struct nla_policy devlink_trap_get_do_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_TRAP_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_TRAP_GET - dump */
-static const struct nla_policy devlink_trap_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_TRAP_SET - do */
 static const struct nla_policy devlink_trap_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -546,13 +351,6 @@ static const struct nla_policy devlink_trap_group_get_do_nl_policy[DEVLINK_ATTR_
 	[DEVLINK_ATTR_TRAP_GROUP_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_TRAP_GROUP_GET - dump */
-static const struct nla_policy devlink_trap_group_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_TRAP_GROUP_SET - do */
 static const struct nla_policy devlink_trap_group_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -571,13 +369,6 @@ static const struct nla_policy devlink_trap_policer_get_do_nl_policy[DEVLINK_ATT
 	[DEVLINK_ATTR_TRAP_POLICER_ID] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_TRAP_POLICER_GET - dump */
-static const struct nla_policy devlink_trap_policer_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_TRAP_POLICER_SET - do */
 static const struct nla_policy devlink_trap_policer_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -588,15 +379,6 @@ static const struct nla_policy devlink_trap_policer_set_nl_policy[DEVLINK_ATTR_I
 	[DEVLINK_ATTR_TRAP_POLICER_BURST] = { .type = NLA_U64, },
 };
 
-/* DEVLINK_CMD_HEALTH_REPORTER_TEST - do */
-static const struct nla_policy devlink_health_reporter_test_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-	[DEVLINK_ATTR_HEALTH_REPORTER_NAME] = { .type = NLA_NUL_STRING, },
-};
-
 /* DEVLINK_CMD_RATE_GET - do */
 static const struct nla_policy devlink_rate_get_do_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -606,13 +388,6 @@ static const struct nla_policy devlink_rate_get_do_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_RATE_NODE_NAME] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_RATE_GET - dump */
-static const struct nla_policy devlink_rate_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_RATE_SET - do */
 static const struct nla_policy devlink_rate_set_nl_policy[DEVLINK_ATTR_PARENT_DEV + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -660,13 +435,6 @@ static const struct nla_policy devlink_linecard_get_do_nl_policy[DEVLINK_ATTR_IN
 	[DEVLINK_ATTR_LINECARD_INDEX] = { .type = NLA_U32, },
 };
 
-/* DEVLINK_CMD_LINECARD_GET - dump */
-static const struct nla_policy devlink_linecard_get_dump_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_LINECARD_SET - do */
 static const struct nla_policy devlink_linecard_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -676,13 +444,6 @@ static const struct nla_policy devlink_linecard_set_nl_policy[DEVLINK_ATTR_INDEX
 	[DEVLINK_ATTR_LINECARD_TYPE] = { .type = NLA_NUL_STRING, },
 };
 
-/* DEVLINK_CMD_SELFTESTS_GET - do */
-static const struct nla_policy devlink_selftests_get_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-};
-
 /* DEVLINK_CMD_SELFTESTS_RUN - do */
 static const struct nla_policy devlink_selftests_run_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
 	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
@@ -691,14 +452,6 @@ static const struct nla_policy devlink_selftests_run_nl_policy[DEVLINK_ATTR_INDE
 	[DEVLINK_ATTR_SELFTESTS] = NLA_POLICY_NESTED(devlink_dl_selftest_id_nl_policy),
 };
 
-/* DEVLINK_CMD_NOTIFY_FILTER_SET - do */
-static const struct nla_policy devlink_notify_filter_set_nl_policy[DEVLINK_ATTR_INDEX + 1] = {
-	[DEVLINK_ATTR_BUS_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_DEV_NAME] = { .type = NLA_NUL_STRING, },
-	[DEVLINK_ATTR_INDEX] = NLA_POLICY_FULL_RANGE(NLA_UINT, &devlink_attr_index_range),
-	[DEVLINK_ATTR_PORT_INDEX] = { .type = NLA_U32, },
-};
-
 /* Ops table for devlink */
 const struct genl_split_ops devlink_nl_ops[75] = {
 	{
@@ -730,7 +483,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_PORT_GET,
 		.dumpit		= devlink_nl_port_get_dumpit,
-		.policy		= devlink_port_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -760,7 +513,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port,
 		.doit		= devlink_nl_port_del_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_port_del_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -780,7 +533,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port,
 		.doit		= devlink_nl_port_unsplit_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_port_unsplit_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -797,7 +550,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_SB_GET,
 		.dumpit		= devlink_nl_sb_get_dumpit,
-		.policy		= devlink_sb_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -814,7 +567,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_SB_POOL_GET,
 		.dumpit		= devlink_nl_sb_pool_get_dumpit,
-		.policy		= devlink_sb_pool_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -841,7 +594,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_SB_PORT_POOL_GET,
 		.dumpit		= devlink_nl_sb_port_pool_get_dumpit,
-		.policy		= devlink_sb_port_pool_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -868,7 +621,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_SB_TC_POOL_BIND_GET,
 		.dumpit		= devlink_nl_sb_tc_pool_bind_get_dumpit,
-		.policy		= devlink_sb_tc_pool_bind_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -888,7 +641,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_sb_occ_snapshot_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_sb_occ_snapshot_nl_policy,
+		.policy		= devlink_sb_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -898,7 +651,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_sb_occ_max_clear_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_sb_occ_max_clear_nl_policy,
+		.policy		= devlink_sb_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -908,7 +661,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_eswitch_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_eswitch_get_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -938,7 +691,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_dpipe_entries_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_dpipe_entries_get_nl_policy,
+		.policy		= devlink_dpipe_table_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -948,7 +701,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_dpipe_headers_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_dpipe_headers_get_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -978,7 +731,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_resource_dump_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_resource_dump_do_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -1012,7 +765,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_PARAM_GET,
 		.dumpit		= devlink_nl_param_get_dumpit,
-		.policy		= devlink_param_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1039,7 +792,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_REGION_GET,
 		.dumpit		= devlink_nl_region_get_dumpit,
-		.policy		= devlink_region_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1059,7 +812,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_region_del_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_region_del_nl_policy,
+		.policy		= devlink_region_new_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1077,7 +830,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port,
 		.doit		= devlink_nl_port_param_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_port_param_get_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -1093,7 +846,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port,
 		.doit		= devlink_nl_port_param_set_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_port_param_set_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1103,7 +856,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_info_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_info_get_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -1126,7 +879,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_HEALTH_REPORTER_GET,
 		.dumpit		= devlink_nl_health_reporter_get_dumpit,
-		.policy		= devlink_health_reporter_get_dump_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1146,7 +899,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_health_reporter_recover_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_health_reporter_recover_nl_policy,
+		.policy		= devlink_health_reporter_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1156,7 +909,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_health_reporter_diagnose_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_health_reporter_diagnose_nl_policy,
+		.policy		= devlink_health_reporter_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1164,7 +917,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.cmd		= DEVLINK_CMD_HEALTH_REPORTER_DUMP_GET,
 		.validate	= GENL_DONT_VALIDATE_DUMP_STRICT,
 		.dumpit		= devlink_nl_health_reporter_dump_get_dumpit,
-		.policy		= devlink_health_reporter_dump_get_nl_policy,
+		.policy		= devlink_health_reporter_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
 	},
@@ -1174,7 +927,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_health_reporter_dump_clear_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_health_reporter_dump_clear_nl_policy,
+		.policy		= devlink_health_reporter_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1201,7 +954,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_TRAP_GET,
 		.dumpit		= devlink_nl_trap_get_dumpit,
-		.policy		= devlink_trap_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1228,7 +981,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_TRAP_GROUP_GET,
 		.dumpit		= devlink_nl_trap_group_get_dumpit,
-		.policy		= devlink_trap_group_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1255,7 +1008,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_TRAP_POLICER_GET,
 		.dumpit		= devlink_nl_trap_policer_get_dumpit,
-		.policy		= devlink_trap_policer_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1275,7 +1028,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit_port_optional,
 		.doit		= devlink_nl_health_reporter_test_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_health_reporter_test_nl_policy,
+		.policy		= devlink_health_reporter_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -1292,7 +1045,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_RATE_GET,
 		.dumpit		= devlink_nl_rate_get_dumpit,
-		.policy		= devlink_rate_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1339,7 +1092,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_LINECARD_GET,
 		.dumpit		= devlink_nl_linecard_get_dumpit,
-		.policy		= devlink_linecard_get_dump_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
@@ -1359,7 +1112,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 		.pre_doit	= devlink_nl_pre_doit,
 		.doit		= devlink_nl_selftests_get_doit,
 		.post_doit	= devlink_nl_post_doit,
-		.policy		= devlink_selftests_get_nl_policy,
+		.policy		= devlink_get_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
@@ -1382,7 +1135,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_NOTIFY_FILTER_SET,
 		.doit		= devlink_nl_notify_filter_set_doit,
-		.policy		= devlink_notify_filter_set_nl_policy,
+		.policy		= devlink_port_get_do_nl_policy,
 		.maxattr	= DEVLINK_ATTR_INDEX,
 		.flags		= GENL_CMD_CAP_DO,
 	},
diff --git a/net/psp/psp-nl-gen.c b/net/psp/psp-nl-gen.c
index 0e426ffac3980..d41f8d33912f4 100644
--- a/net/psp/psp-nl-gen.c
+++ b/net/psp/psp-nl-gen.c
@@ -28,11 +28,6 @@ static const struct nla_policy psp_dev_set_nl_policy[PSP_A_DEV_PSP_VERSIONS_ENA
 	[PSP_A_DEV_PSP_VERSIONS_ENA] = NLA_POLICY_MASK(NLA_U32, 0xf),
 };
 
-/* PSP_CMD_KEY_ROTATE - do */
-static const struct nla_policy psp_key_rotate_nl_policy[PSP_A_DEV_ID + 1] = {
-	[PSP_A_DEV_ID] = NLA_POLICY_MIN(NLA_U32, 1),
-};
-
 /* PSP_CMD_RX_ASSOC - do */
 static const struct nla_policy psp_rx_assoc_nl_policy[PSP_A_ASSOC_SOCK_FD + 1] = {
 	[PSP_A_ASSOC_DEV_ID] = NLA_POLICY_MIN(NLA_U32, 1),
@@ -60,13 +55,6 @@ static const struct nla_policy psp_dev_assoc_nl_policy[PSP_A_DEV_NSID + 1] = {
 	[PSP_A_DEV_NSID] = { .type = NLA_S32, },
 };
 
-/* PSP_CMD_DEV_DISASSOC - do */
-static const struct nla_policy psp_dev_disassoc_nl_policy[PSP_A_DEV_NSID + 1] = {
-	[PSP_A_DEV_ID] = NLA_POLICY_MIN(NLA_U32, 1),
-	[PSP_A_DEV_IFINDEX] = { .type = NLA_U32, },
-	[PSP_A_DEV_NSID] = { .type = NLA_S32, },
-};
-
 /* Ops table for psp */
 static const struct genl_split_ops psp_nl_ops[] = {
 	{
@@ -97,7 +85,7 @@ static const struct genl_split_ops psp_nl_ops[] = {
 		.pre_doit	= psp_device_get_locked_admin,
 		.doit		= psp_nl_key_rotate_doit,
 		.post_doit	= psp_device_unlock,
-		.policy		= psp_key_rotate_nl_policy,
+		.policy		= psp_dev_get_nl_policy,
 		.maxattr	= PSP_A_DEV_ID,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
@@ -147,7 +135,7 @@ static const struct genl_split_ops psp_nl_ops[] = {
 		.pre_doit	= psp_device_get_locked,
 		.doit		= psp_nl_dev_disassoc_doit,
 		.post_doit	= psp_device_unlock,
-		.policy		= psp_dev_disassoc_nl_policy,
+		.policy		= psp_dev_assoc_nl_policy,
 		.maxattr	= PSP_A_DEV_NSID,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
diff --git a/net/shaper/shaper_nl_gen.c b/net/shaper/shaper_nl_gen.c
index 76eff85ec66df..4de88fc67a8fb 100644
--- a/net/shaper/shaper_nl_gen.c
+++ b/net/shaper/shaper_nl_gen.c
@@ -51,12 +51,6 @@ static const struct nla_policy net_shaper_set_nl_policy[NET_SHAPER_A_IFINDEX + 1
 	[NET_SHAPER_A_WEIGHT] = { .type = NLA_U32, },
 };
 
-/* NET_SHAPER_CMD_DELETE - do */
-static const struct nla_policy net_shaper_delete_nl_policy[NET_SHAPER_A_IFINDEX + 1] = {
-	[NET_SHAPER_A_IFINDEX] = { .type = NLA_U32, },
-	[NET_SHAPER_A_HANDLE] = NLA_POLICY_NESTED(net_shaper_handle_nl_policy),
-};
-
 /* NET_SHAPER_CMD_GROUP - do */
 static const struct nla_policy net_shaper_group_nl_policy[NET_SHAPER_A_LEAVES + 1] = {
 	[NET_SHAPER_A_IFINDEX] = { .type = NLA_U32, },
@@ -116,7 +110,7 @@ static const struct genl_split_ops net_shaper_nl_ops[] = {
 		.pre_doit	= net_shaper_nl_pre_doit_write,
 		.doit		= net_shaper_nl_delete_doit,
 		.post_doit	= net_shaper_nl_post_doit_write,
-		.policy		= net_shaper_delete_nl_policy,
+		.policy		= net_shaper_get_do_nl_policy,
 		.maxattr	= NET_SHAPER_A_IFINDEX,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
index 4aca51396a9e2..3d02f2a1b0811 100755
--- a/tools/net/ynl/pyynl/ynl_gen_c.py
+++ b/tools/net/ynl/pyynl/ynl_gen_c.py
@@ -1276,6 +1276,7 @@ class Family(SpecFamily):
         self.kernel_policy = None
         self.global_policy = None
         self.global_policy_set = None
+        self.op_policy_names = None
 
         super().__init__(file_name, exclude_ops=exclude_ops)
 
@@ -2816,6 +2817,48 @@ def print_ntf_type_free(ri):
     ri.cw.nl()
 
 
+def kernel_op_policy_name(family, op, op_mode):
+    """Name of the request policy of @op in @op_mode, without _nl_policy.
+
+    With split policies, ops whose requests take the same attributes of
+    the same set share the policy of the first such op: a policy is an
+    array up to the highest attribute it takes, so a family whose ops all
+    take a late attribute would otherwise repeat a large, mostly empty
+    array for every op.
+    """
+    name = op.render_name
+    if op.dual_policy:
+        name += '_' + op_mode
+    if family.kernel_policy != 'split':
+        return name
+
+    if family.op_policy_names is None:
+        family.op_policy_names = {}
+        owners = {}
+        for other in family.ops.values():
+            for mode in ['do', 'dump']:
+                if other.is_async or mode not in other or \
+                   'request' not in other[mode]:
+                    continue
+                key = (other['attribute-set'],
+                       tuple(sorted(other[mode]['request']['attributes'])),
+                       other.get('config-cond', None))
+                own = other.render_name
+                if other.dual_policy:
+                    own += '_' + mode
+                family.op_policy_names[(other.name, mode)] = \
+                    owners.setdefault(key, own)
+
+    return family.op_policy_names[(op.name, op_mode)]
+
+
+def kernel_op_policy_is_shared(family, op, op_mode):
+    own = op.render_name
+    if op.dual_policy:
+        own += '_' + op_mode
+    return kernel_op_policy_name(family, op, op_mode) != own
+
+
 def print_req_policy_fwd(cw, struct, ri=None, terminate=True):
     if terminate and ri and policy_should_be_static(struct.family):
         return
@@ -2832,9 +2875,7 @@ def print_req_policy_fwd(cw, struct, ri=None, terminate=True):
 
     max_attr = struct.attr_max_val
     if ri:
-        name = ri.op.render_name
-        if ri.op.dual_policy:
-            name += '_' + ri.op_mode
+        name = kernel_op_policy_name(struct.family, ri.op, ri.op_mode)
     else:
         name = struct.render_name
     cw.p(f"{prefix}const struct nla_policy {name}_nl_policy[{max_attr.enum_name} + 1]{suffix}")
@@ -3061,11 +3102,8 @@ def print_kernel_op_table(family, cw):
                     struct = Struct(family, op['attribute-set'],
                                     type_list=op[op_mode]['request']['attributes'])
 
-                    if op.dual_policy:
-                        name = c_lower(f"{family.ident_name}-{op_name}-{op_mode}-nl-policy")
-                    else:
-                        name = c_lower(f"{family.ident_name}-{op_name}-nl-policy")
-                    members.append(('policy', name))
+                    name = kernel_op_policy_name(family, op, op_mode)
+                    members.append(('policy', name + '_nl_policy'))
                     members.append(('maxattr', struct.attr_max_val.enum_name))
                 flags = (op['flags'] if 'flags' in op else []) + ['cmd-cap-' + op_mode]
                 members.append(('flags', ' | '.join([c_upper('genl-' + x) for x in flags])))
@@ -3652,6 +3690,8 @@ def main():
                 if parsed.kernel_policy in {'per-op', 'split'}:
                     for op_mode in ['do', 'dump']:
                         if op_mode in op and 'request' in op[op_mode]:
+                            if kernel_op_policy_is_shared(parsed, op, op_mode):
+                                continue
                             cw.p(f"/* {op.enum_name} - {op_mode} */")
                             ri = RenderInfo(cw, parsed, args.mode, op, op_mode)
                             print_req_policy(cw, ri.struct['request'], ri=ri)

base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0

