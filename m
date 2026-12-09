Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C2B606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iW0oUnIG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iW0oUnIG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AECD11242E;
	Wed,  9 Dec 2026 16:16:58 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013065.outbound.protection.outlook.com [52.101.72.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78F3889B78
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:47 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=cAOsR0r++sWDHWOKsi6+MI8nhEfsJqSWD6UM7ledaTnEFAr40PsXNFxgFYuw0QrgF0JP8auSVy0/JpWQk5SrVGLpQGHdE0LeR7LwyZwBwK4D8LVqSKwdGGoz9pDZBojT1Hs2PaPKaF6lqn1o5arME/dA06cjKYgkud0cM0xSu5eMLTJj3EHE9F81QvNz653npPHL5VHqWZCUIU+i8MCKLHJfUjIC2Fy8sy2B92m1o9T2MBfX2bE8x/UscDaBwX+vIDvKyb//34vBCsa2q6CLIUe79YbY9WPBAl1N+z2Un9EjAiVv6deBaQXV/j+XAxABmylcEc6ZYJpznRSCa++7dg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V3NburZhVmLNW2vvmoJlxBnmUTzOPGKxL7B/kMqy1eA=;
 b=y2FQN5JuEvCBjCBXqRpsTnfpKxnYyzpbtWsYx6BmwWiL1SAM+js9NFE8XaccBXVdbQSkN9qXsXrIAwcXnA5YhSQQq01iCwVFxxoyoYvS1EEgCM1UkQ0ZcPyA1jAhT3qVt9gV4QN+hz3WbTt+BAsYp5LR9gWo0Ia50LknRSN7TjCcqUBvzPXBl9kDAGnISBei4Zl7ml3Fo8gCXSpqSlr88MBkCtPzuwovjRhju5pnb0vyqSi4GnafLLQcOt0+TEsu5PzIyosj4wXV4olv2G8cua/GLxzjrkSj0dtnakRIDDBe+lf45oTb3eTLb6UyL+aW8pl3c6A8Bj3rzXvB1qphNA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V3NburZhVmLNW2vvmoJlxBnmUTzOPGKxL7B/kMqy1eA=;
 b=iW0oUnIG5/d+VzGItbZBY20rEDKAQxh6SqcZqUzYi/T/lrZYl79oi8gwJ1mKQLqL6CAn3fF0cjCF3noTz59N4m+UbT3pNVCcZ6H2zYBxZeVhSNPKuXepb74gG+S3YQHikVBls+0wF/SqlIIASy9E6L5HZCKxSPyWXG34uqm7lqA=
Received: from AM6P192CA0002.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:83::47)
 by GV1PR08MB8667.eurprd08.prod.outlook.com (2603:10a6:150:85::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:41 +0000
Received: from AMS1EPF00000097.eurprd02.prod.outlook.com
 (2603:10a6:209:83:cafe::13) by AM6P192CA0002.outlook.office365.com
 (2603:10a6:209:83::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:16:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF00000097.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jesKtbQh/3Tu6c4Ck5N7liUJ+tjGdZ05VIUXHPASP43wQpk0M0akcNH8LPWvi8d1GVkPdcnNSXI7rrCxcIEy06TBaMga5QNBmxNH/5tTEvcKrDtriRJsQDMDCFJxKhRgccznaDZp1gd85LQYYgtAliEmCJrpbp1YjtUXOlCNNbB5blaUiGEmu0fuuTM6PXEWF3A88SOv+2kzH6WPzSD8N+Y36D/3lNx21ln+OW53PAWWurGkMjof+7XjHxIUq/lWS5OLF0bOmeKup/p0H0yl8CTWFI2XztCWGu7k5SrTuRah5ZzdwzOBAFRlhHvcDJ3xXnDGaxZiIcwJDJ6066obPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V3NburZhVmLNW2vvmoJlxBnmUTzOPGKxL7B/kMqy1eA=;
 b=H9aolX0uEpjsiwVMsQn1ID9O+jliW9hNKWzhL9XZAi9etZ2mstRrDYLztFuW+pn+r2mP7tBmQGoeEAq+rVAsYr77uzfy2kR67VxZ/zMTfF0TvFjmHZzB/UZ9INe+VQpML3zoLNCdwrla3V4x3WYW4IX2K7iOr9IC7G4lY3qfo8ujMksF+0PXrSdNHpGRaEEJ4iJ1GG+tjrEnQSoYYUaDnxp/1pVS80X6t+Hgt9xui4jCCAwQIvsmKrFVLX7xt6Ri4z+eon+VxNiloRYfF0fIVpBXtnba5PzYxA6AwgxgyvkciVEIxGOupXx994ZpJXKxDVxM0y0GqOr3KpvrR+bkhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V3NburZhVmLNW2vvmoJlxBnmUTzOPGKxL7B/kMqy1eA=;
 b=iW0oUnIG5/d+VzGItbZBY20rEDKAQxh6SqcZqUzYi/T/lrZYl79oi8gwJ1mKQLqL6CAn3fF0cjCF3noTz59N4m+UbT3pNVCcZ6H2zYBxZeVhSNPKuXepb74gG+S3YQHikVBls+0wF/SqlIIASy9E6L5HZCKxSPyWXG34uqm7lqA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by DBAPR08MB5560.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:08 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:08 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v3 07/17] drm/panthor: Route arbitration events
Date: Wed,  9 Dec 2026 16:14:59 +0000
Message-ID: <20261209161518.3540772-8-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0438.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::11) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|DBAPR08MB5560:EE_|AMS1EPF00000097:EE_|GV1PR08MB8667:EE_
client-request-id: 32c79f2b-f509-4abe-ba95-764edcea1fe3
request-id: 829ce924-c220-4be1-690e-08df560fbbaa
X-MS-Office365-Filtering-Correlation-Id: d14de541-835b-4149-d469-08df560fcf2b
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|6133799003|18002099003|261022075727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: XgyoSyULSG00hem19H11OxNzE/Mn5im9i12qKHcwGsHBt9/TsyOdHWNEPhJr1sozv7XEgpRA3PJWjiDLpXCSFYS4n7xQfoCFAXiZfyrjdV0Kq3A/2J0/nK/7msKuOdHbxv3NTbohW+zdsijo24WX13d49B2PuDfLwt8ZeCLu66jfM/iA94Dj9l+SsBaV4XMQKcgQShew3WvUZoDUimF4jAXxw5bHGP+XIa/Mdgd6x3pWvgqCq9ZscyXCOVNM9mL0Hc9lS1hdLft2LYaCaB5XjmREdueg3XFgGm9zZoGZvDS/p4jOzrwkhWkDk/LcZTp5EyzcRB6edgUSwUAz9FxNpWaPx3Rz01PWBbM8w0ft1fijfdGXxcQ5Yeidg6Apt0TEevmd9yxBQVI5oNDCrgkvZWAchFviv7nhUFIC+d4vRhcPjaPcUygaetaca3HfYWE3A9/WEkDP1uXX1/mmMXx1sShH0wLdQKqUG2ejoBu3Ws6zpk7wiJ1S1SGBkFGfbcuQUbYV7/NEBRchEZYUqldyRiMeMapQj4/YdCns8iBjqiJFKF0FxrJ4wkPppbqFiPUAQs0oxoQDUnfc7uEmDT7bY3UlnFYiLBC1fSwd0YEuMgXXzvkSFeE40JHp/FsrPHcqbIZvWTTEYC8YZAqb0WsbarpF845ZAkGU2xFFvv/n5uo=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(261022075727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: iM2XuVLFyxvRAVkdtrQMrFZHG2LvsVXtat7Vk3LbWYaxLdvlVLj2LJcBKcz6ngFiJLXEIMw9mXhMnt/N7NeEMOfySzZdNQ28TbfnOBEb+FzUVTfjV+OksvTCkUZWCj91WZ4DEARPSnuBWEIkBACOnpyYbq6041IWoJ1gxj1jaKBXlhsPygrwfMTd2D/YMXb+PXNbq/D62kbkqSjgnsiz40Ki0xV1gZJrtwB7guGdbt3xg6y1sGye5tO1TaEvCoY6LcBYaRzpoIDqkPEcKAKhd2A9Ksal7FXvRGxorfnFbV79bP2J7PxWPXTYoRTmizadLuFFPmPFCcilQ74Afq+V9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5560
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 829ce924-c220-4be1-690e-08df560fbbaa
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|1800799024|82310400026|376014|36860700016|35042699022|23010399003|11063799006|56012099006|18002099003|6133799003|22082099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|10067099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: l+WQIrL3YdPBypkwSetnIwwVkAUij78ZcS4v5Ln6tBpz4otSGv/PiqVFAlFfEeGeYEQ99Wt8d2gM1hDpJQ2mrTImBPRktJMArVHRoUD00jJ3u9KWmiQSWK3+XfqxQYblQbSYD2QnGf13m1XBJOWFmX/vk/EL1CX9nQqAWzTpJvrxKssBXlGLqNXEY9H9gU521aBjERTGf8LdFfKSzoc6njGXSk7bJYCskT2ZRppB/6a7kA4OMjh3F6KMGfjCv1u+21T3zuyc+OXt4IoVqAiQnd45eKxaDPn1YkxCk9y2JqDU3pfyMZN2bM3yzr2ywK05G8RosYj98MOG7jiOsNKMTjG4AVvpxE/m5ml+wmR1HgOeA8LJNklo8Ta8izhVOPWETUydTnUCZnZqLxK44hDoTQkc60G4WNYzu6plmNBT4JcCki1X+KPSb6e3/ftg3LkC2HzVSr+tjOr78MiCGWMuqyoJtiabVQyTTXJKnBTOow9F5WBZacHyMcQuxGssuB+Zb5WtjcLRwJXqiDhrM+/E4LCiJmBatiqbVqfhAwGAW7rAd4/l06jqIFoL934rDSyqgDRyQt0aU1g46IYHafOPeaBImB1MMU8G+KLJxzuYkGE+tuhciarjbB3Rm3OGeHvTT95qVE6cIPd1eb568JXfShk5YiCrgFKjHV4+nw63R1gq8NB5F17KpZ/zy9cZfUE6ofyrEz0JffWNAMfPqCgytQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(1800799024)(82310400026)(376014)(36860700016)(35042699022)(23010399003)(11063799006)(56012099006)(18002099003)(6133799003)(22082099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JRfAnWoNRGlxPnFq2w8/0T7z8tJamhExsKN+OIbUk+JW966QRJ1MmeocLFexfCKTrHhEo1FZmjHFZjau2eUE/7BubLvdXPPSsbEW6CPHRySYdxEWDbyUAK4rrhhdmHrUeEV23+PBMEOlfZ8lccpq0Inwzg9HH/XVSVG1KcarkFtPsEpnR8ot2o24R/MeasZye73gtoyF3K3u2ehLvOnzdj5i52/NscAlzWq9KsQLUG9z116TV0kdCAyx2bkF/kK6Do83zT2zc7qszHQlZWSosXQUUyf1i+TPH3UBp1cnRpjkgCDVawqZW3R/eyGAY1OCG1IgG0XIPDBkvL3+PILF2LT6hYnhJWOBRX3hH2xgQ0h98hUD9pBeMGKTK2Zue9gQYUDf/gngLeZgabCMdvku9Y5s5bE4aGpemCOIGfS/sUc0XzhNpNRa5CZw2Xpjvgiq
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:40.9137 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d14de541-835b-4149-d469-08df560fcf2b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8667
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

Connect resource-group message handling, the arbitration scheduler and
partition control.

Forward GPU request and idle messages to the scheduler. When a partition
reset completes after firmware yields GPU access or a CLOSE_WINDOW
command, report the active access window as stopped.

Add callbacks that let the scheduler grant GPU access, request a yield
and close access windows.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Align with sched to AW interface changes.
v1:
- Notify arbitration scheduler when RESET_DONE completes due to
  close_window, as well as due to yield by Panthor FW.

 .../panthor/arbitration/panthor_arbitration.h |  6 ++++
 .../arbitration/panthor_arbitration_drv.c     | 28 +++++++++++++++++--
 .../arbitration/panthor_partition_control.c   |  9 ++++++
 .../arbitration/panthor_resource_group.c      |  4 +--
 4 files changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index 8d4c0aab12666..1350a5982a93b 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -34,6 +34,12 @@ struct panthor_arbitration {
 	struct panthor_arbitration_sched *sched[AM_ARB_MAX_PC_COUNT];
 };
 
+/* AW to Arbiter events */
+int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 aw_id);
+int panthor_arbitration_on_idle(struct panthor_arbitration *adev, u8 aw_id);
+int panthor_arbitration_on_stopped(struct panthor_arbitration *adev, u8 aw_id);
+
+/* Arbiter to AW events */
 int panthor_arbitration_on_grant(struct panthor_arbitration *adev, u8 sched_id, u8 aw_id);
 int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id);
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index f26dcdcbc9198..48016d0d88557 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -57,20 +57,42 @@ static int panthor_arbitration_runtime_resume(struct device *dev)
 	return 0;
 }
 
+/* AW to Arbiter events */
+int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 aw_id)
+{
+	/* TODO: AW to PC assignment */
+	return panthor_arbitration_sched_on_request(adev->sched[0], aw_id);
+}
+
+int panthor_arbitration_on_idle(struct panthor_arbitration *adev, u8 aw_id)
+{
+	/* TODO: AW to PC assignment */
+	return panthor_arbitration_sched_on_idle(adev->sched[0], aw_id);
+}
+
+int panthor_arbitration_on_stopped(struct panthor_arbitration *adev, u8 aw_id)
+{
+	/* TODO: AW to PC assignment */
+	return panthor_arbitration_sched_on_stopped(adev->sched[0], aw_id);
+}
+
 /* Arbiter to AW events */
 int panthor_arbitration_on_grant(struct panthor_arbitration *adev, u8 sched_id, u8 aw_id)
 {
-	return 0;
+	/* TODO: AW to PC assignment */
+	return panthor_partition_control_open_window(adev->pc[0], aw_id);
 }
 
 int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sched_id)
 {
-	return 0;
+	/* TODO: AW to PC assignment */
+	return panthor_partition_control_yield_now(adev->pc[0]);
 }
 
 int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id)
 {
-	return 0;
+	/* TODO: AW to PC assignment */
+	return panthor_partition_control_close_window(adev->pc[0]);
 }
 
 static int panthor_arbitration_probe(struct platform_device *pdev)
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
index 330d0bf5fd375..d8fdafbf31864 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -198,13 +198,22 @@ static int window_open(struct panthor_partition_control *pc, u8 aw_id)
 
 static void partition_handle_reset_done(struct panthor_partition_control *pc)
 {
+	bool notify_stopped = false;
+	int aw_id;
+
 	scoped_guard(spinlock_irqsave, &pc->lock) {
+		aw_id = pc->current_aw;
 		pc->current_aw = AW_UNASSIGNED;
 
 		/* RESET_DONE from CLOSE_WINDOW */
 		if (pc->closing)
 			pc->closing = false;
+		if (aw_id >= 0)
+			notify_stopped = true;
 	}
+
+	if (notify_stopped)
+		panthor_arbitration_on_stopped(dev_get_drvdata(pc->dev), aw_id);
 }
 
 static irqreturn_t partition_irq_raw_handler(int irq, void *data)
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index e413cfd9e6d25..26b22461f6d39 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -163,10 +163,10 @@ static void rg_handle_message(struct panthor_resource_group *rg, u8 aw_id,
 
 	switch (msg_id) {
 	case VM_ARB_GPU_REQUEST:
-		/* TODO: on_request */
+		panthor_arbitration_on_request(dev_get_drvdata(rg->dev), aw_id);
 		break;
 	case VM_ARB_GPU_STOPPED:
-		/* TODO: on_idle */
+		panthor_arbitration_on_idle(dev_get_drvdata(rg->dev), aw_id);
 		break;
 	default:
 		dev_warn(rg->dev, "Invalid message (0x%llx)", message);
-- 
2.43.0

