Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97755606A334
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=W1j5e2Kg;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=W1j5e2Kg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0555D1134FB;
	Fri, 11 Dec 2026 16:08:15 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010058.outbound.protection.outlook.com [52.101.69.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39027113503
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:04 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Ep7zVEk0Z9+XqLTiZjmfa+OkkQd7zOXjdGxqqEspG7g46Tr1rOuZ0OprWDClEHUVrFqcSOLkq3sJgTWAjPkEgMkgK5/tsM4LlEQE0/o/LSw/qfU9RjAg2eGEttcXC+/5Bhh/JkrdVQeJ8WRqlzr32Wmx8B5iOIJUAOKxEaVpCCFIBAU3USUJ55hJoxCbjv+k+3fRL/bNCO+im6IzYx9Pl6XqVz2KuzLVl2S1bRGpE4NtBPSCgU9L+4/wJJcar+GT434/54YAEUMcll3/Xt3fd1xWwWbYIgU7w2TRwb7UOn6VhSM+LAYXdqzlVHdtvgcFVjYYdUPeelDQIbLmV2PZIg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DL0tKQAs4jZhPdG77ne7om/TcM0t7UMWJE46FwUI0hM=;
 b=ygXo4diDD6GnfqZ3TCvnMQpokdRu3P0bdXbOxfaLA0yuYup+93+TCPbXmKZOXsfqoyzNktic72PmZ7ToVMj/d42fdhzf9GGqP8PWogFQYrHsrBNRps86s2fjzjDT5oO3rVAY2CYK5SNN9Eh9exo9OaAE6Y3dWRIxGLoAqjXAMtXhcskjJ8pV5nOEhYSYQeILt72QsZiwpzijwtWhZ7VWdYna1yU21PSgbeT4Y21H/6ePHpkUFvWHIEErOQY4HNSZPioQ2Tvm3Jg9vpkfbdm0/YHXs4WF0hshM+eMGkCU9LgEpuKng3Cha7wKZqdaofM9Fza/A2t7+7aExYKy1I2F9Q==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DL0tKQAs4jZhPdG77ne7om/TcM0t7UMWJE46FwUI0hM=;
 b=W1j5e2KgoCLxE/VZGlS9ARy3LBuXqkrJVaKM0msfG50L/rKu1Jr2fzO1pAqxeleQ8HhRY55FeCQwzEZmiH1ENATAwvLlhb8MVzVCQo/Z/G0EZLbYO9AzlLzS71zIQVCcIacFFq22Uvj6Tuk4Amx2FwSrZN5+kdGhnKnj4PfEyfc=
Received: from DUZPR01CA0149.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::25) by DU0PR08MB8639.eurprd08.prod.outlook.com
 (2603:10a6:10:401::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:07:51 +0000
Received: from DB1PEPF00050A00.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::99) by DUZPR01CA0149.outlook.office365.com
 (2603:10a6:10:4bd::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:07:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF00050A00.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMNCVNMkVXqvzAYsSHwYH9FkRq7NRstqYL3N5EWF9l2krYtXsJx/kiKssetS/NBwvdUv+w4QgU2Yki/TbRuR0UMzBSXSokq/ShvfvmOFTIjXv19WD4wBHtllat59zbMLhNuVrO9cRZaf5uEqj8dfTz6YRwM4i8QNVcMMdGBB8yFhqtbjJw8iXRAHHFNqLxegLhEHadNA3Ema7e/ni281rPgBGiSkZKBvu8zit9Vcu0FQxdQJW2fuY/A02jjMEi0s+OZvaP6ibPioIsHYQM65BWIudPp6tsIEgwm7e0axStEo4l0QZ5VD5sCasJ0vPcr4NkmT29q8wLffb67sX/ULzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DL0tKQAs4jZhPdG77ne7om/TcM0t7UMWJE46FwUI0hM=;
 b=K8H5duYTD5kfH3ndk/Z7bmqxIozJWT2YmKjToLUBr/doc983TSMJNauhZMN4X548r/eJjpeiNvhTIqVdwx2N3/nMv1au37g9K9gh7/eDjnB7dnqi5ion2tYf1A5VNCGM3usGoA7UjTiYQeb16ZmQ1bIvC6/lvhm6tOjtIu9EvmOicD09Nudfh/7Ra/xCa0+Gzk0L48WN+IXhOcbYDr01OtS56uw/O8V2BU9nKxOGRx4IrqsEzQz+W8kzjKz+IF3cAL5+rLwFooEYjbpb5yOCBuPf6xRrcqYF5UgmzFw2/BxnRXg7B9Y0r1JO/oOm/G2Unp6rCPS7zXcZj4mpJ4Mg5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DL0tKQAs4jZhPdG77ne7om/TcM0t7UMWJE46FwUI0hM=;
 b=W1j5e2KgoCLxE/VZGlS9ARy3LBuXqkrJVaKM0msfG50L/rKu1Jr2fzO1pAqxeleQ8HhRY55FeCQwzEZmiH1ENATAwvLlhb8MVzVCQo/Z/G0EZLbYO9AzlLzS71zIQVCcIacFFq22Uvj6Tuk4Amx2FwSrZN5+kdGhnKnj4PfEyfc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by GV4PR08MB097862.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:16 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:16 +0000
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
Subject: [PATCH v1 04/13] drm/panthor: Configure AMBA and L2 per resource group
Date: Fri, 11 Dec 2026 16:06:26 +0000
Message-ID: <20261211160642.652431-5-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LN2PEPF000202D2.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::596) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|GV4PR08MB097862:EE_|DB1PEPF00050A00:EE_|DU0PR08MB8639:EE_
client-request-id: 04f21073-7697-4e73-bd9c-35403b8cd288
request-id: c9e88f81-93d0-4ae8-1620-08df57a0d323
X-MS-Office365-Filtering-Correlation-Id: 80864c43-7dd8-4e92-0eae-08df57a0e700
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 2z0f3NqhgAVAQ3jFV24Uc+8dtvcrFVHVvjTMHTGzBAcQSpM9uUxHlfk71wcraB5UTKngpEn7P3OdZC7nwjz+AY0a9vNysvre/p0EmSz3ze+iuzS8ucblsAKqS7/P5MPO8sA0hCTBC9Nr6kjOkOpRCkwIpmi9rAxp1TLk6/d0dBeKtaoSA2XTbuXNyxg1/oI/UNu/wazYIO4wNuZUlYDA5Cu2hkF9PxIcF8AD14R2Ywoh2yYyYxIAQyg3dwvrH/L91KUflZoVQQ5FDjrIixlo/F8lpl48IUvCw0BDFMjgHKON45arhbz+8xXvHMYwREs1AxkLhTpnI0gqCNiUQaum9EJA1/myobsumXxhvkIEaw2vc79K4i7rOj/33XHqihD1Wn2t0scvfLyoP1EZrI60o28oxAgHos/pMjJiawGpLXxnFy5W/dWMilr65WTLCp+5XnDTd4mOxKw2MuVuz/Wpp1YUhGd0xtqwn5IYve+bOi3VkdLsCA8pR0xUHKKbufbJknSaayEG9tVdMMXVHq0xTRZMl/Pl0jzT682JINOlxyJN7vQRiGU7Z22KhoA0OZgrGz8KZ+CK8PM6JGZYQQYhilseRt607SBTVUfXsqQfGquKeZKyyZ+zNXwdhkJtCwTIpD3W8FHrLohzICBDL2eH8mkHoZ2kUqY6G1nHMv7oF30=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: IeXegPGpflpF3pwwkE74SDPB4I8jro8ufW+zqDlRvEjZTRkSwe8njhoxYH6IixJ1gTcNy8S9zhMopm2kR51pH2WM2kWkg3HCwXzfAhyN8NlpK6Yvfn8tbtkkUf9uO/xcNyv1kHTg6NQrHm1lAfppT0iOSjom6P+9B3eebK++vws5PtwsLrAs1paExHE1emgnIzPmtGz6gaKpg+pSjG+NJxF6+Kq5YHlhTGCgT+HzLCSDgYCMry0/TeQ0iC6cNz2fuohORe5iCe/mAPRW1o8+q6qlj/Vj9vmF9LUQNJ2tTYR9m7MeG2BqoiS4jbIf3ZEBbUcFlBTQWHvTYViCysVQ4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR08MB097862
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF00050A00.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c9e88f81-93d0-4ae8-1620-08df57a0d323
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|23010399003|1800799024|82310400026|36860700016|35042699022|376014|11063799006|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: kIyFlRWZ3EqvEVe1xZNSgVpmJgLHnjZKxsNpOPvDhpXGAwn7RBkNAEUTgfGcEprVobOV98slTuHXvZwA30IuKh9kLaxYfoYPdxt4joP32kev3I+h3E1kEYGFzOU6cXtwVa15t3dBbR0GONWcUEG07WUc8Pwg/eqsCawtyVFNxFAtnLSl9Z3FUCKCsxW+mEr6TdOuqG2VfjQmr+2m2SIuoeixmo90OB8VTJPlbwvlx52ylmRz5jogjLfU4iiye9sUuTfnmfMn4l0yMCgAHBXfKA5zpgESMIdaG0awkMVf+k7MAeHnFFkOsqEMPi/7GSgFornjswfgquoiivhcqGzbliNwr/ETMHKu6kiMdaQmeJEl8zR/qLYxIT4G9psZuHg1s5iHg5kHSUr5XZVpRLIAjeXsFePD5pXL3qINHzWeYWpC4Cxu14ZstMC+nuIOyrq7wQi1ahEshxCQaS8FmapxkuYWI39EUw9gMyz95oaaqY4hrFbl8E6FsLm+GTFHo5SxId1NEZ8A55Vru1uOoNaxxVmFgaNwmMJTj/7I1XoMHlp5lWW1PPujHzhNSCmzsTvCdOTomYJlG/KmEa/VCguLqDq9umYKjN3u3cRHLUGav6bK8U86qL+Mmo82FXI/ZchpXt5HmwJ5gmp/p9Qt1GinXGdYXnZC+TdenZchXt4tnQSAKMxqoCUmKNo+NgRtU3mjkdbKDEDJ3KB1pN3YeAr+ow==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(23010399003)(1800799024)(82310400026)(36860700016)(35042699022)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x3A/0SLiRdQE+OCjb9SKRc5xGCi2JehWbKVTrY+RoAXEb/S4ytFIhTF/e9KkENgIvHYSPC9GHRf6O49pUpWK0tNN/a5YEbmZ1jqUIyAbDvQ+ysZe5PnwA65c6BbakujSC7PJoISGeRBgGagHOf2eZDIR2IfKHxfapfzO3rR9A7BxlzDcLI4kkadIlzgHut2QyYTKT1Zzns8Iiw8wIIX4WjxucnGSOlneAxIhDn02C14uVn4Q4tuPvuS98M8PWST89iQjQQfGEKRKfQ5a5JsaLDWabfiezBSQi+QZ6iDci9il1h0T58UmO3Imfm7c+sLFZw+KnwB2lG94kVdhnCKwzzV07X542tLH9rVm/kCuX+vaTGYyybT5NHMe0/CIpU+UFTHiJi7YswTPhNHKvHTH6eiQMaKNnM7R840dAkoc4HpDPb+9ppi/DYLJMCuvXWtr
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:49.0597 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80864c43-7dd8-4e92-0eae-08df57a0e700
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF00050A00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8639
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

Read the resource-group nodes referenced by arm,resource-assignments
to configure WriteNoSnoopFull transactions, PBHA propagation and L2
slice hashing. Use the default hash when a group omits its hash values.

Cache the settings at probe and program the AM_SYSTEM registers for
each resource group after reset and on runtime resume.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../drm/panthor/system/panthor_system_drv.c   | 250 +++++++++++++++---
 1 file changed, 210 insertions(+), 40 deletions(-)

diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
index e076b1753da2..4383e173ca73 100644
--- a/drivers/gpu/drm/panthor/system/panthor_system_drv.c
+++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
@@ -41,10 +41,42 @@
 #define   AMBA_COHERENCY_PROTOCOL_GET(x)	FIELD_GET(AMBA_COHERENCY_PROTOCOL_MASK, x)
 #define     AMBA_COHERENCY_ACE_LITE		0
 #define     AMBA_COHERENCY_NONE			31
+#define   AMBA_SHAREABLE_CACHE_SUPPORT		BIT(5)
+
+#define L2_CONFIG				0x304
+#define   L2_CONFIG_PBHA_HWU_MASK		GENMASK(15, 12)
+#define   L2_CONFIG_PBHA_HWU_SET(regp, x)	FIELD_MODIFY(L2_CONFIG_PBHA_HWU_MASK, regp, x)
+#define   L2_CONFIG_PBHA_HWU_GET(x)		FIELD_GET(L2_CONFIG_PBHA_HWU_MASK, x)
+#define   L2C_SLICE_HASH_ENABLE			BIT(24)
+#define L2C_SLICE_HASH(n)			(0x310 + (0x4 * n))
 
 #define AM_SYS_RESET_SLEEP_US			10
 #define AM_RESET_TIMEOUT_US			(20 * USEC_PER_MSEC)
 
+#define DT_ASSIGNMENTS				"arm,resource-assignments"
+#define DT_WRITE_NO_SNOOP			"arm,write-no-snoop-full-transaction"
+#define DT_PBHA_PROPAGATE_MASK			"arm,pbha-propagate-mask"
+#define DT_L2C_HASH_VALUES			"arm,l2-hash-values"
+
+#define L2C_SLICE_HASH_COUNT			3
+
+/**
+ * struct panthor_system_rg_dt_config - Resource group device-tree configuration
+ */
+struct panthor_system_rg_dt_config {
+	/** @write_no_snoop_full: Enable WriteNoSnoopFull transactions for this group. */
+	bool write_no_snoop_full;
+
+	/** @l2c_slice_hash_enable: Use the L2 slice hash values supplied by DT. */
+	bool l2c_slice_hash_enable;
+
+	/** @l2c_slice_hash: Values for the L2 slice hash registers, in register order. */
+	u32 l2c_slice_hash[L2C_SLICE_HASH_COUNT];
+
+	/** @pbha_mask: Bit N selects PBHA bit N for propagation to the external bus. */
+	u32 pbha_mask;
+};
+
 /**
  * struct panthor_system - System device
  */
@@ -67,6 +99,9 @@ struct panthor_system {
 	/** @coherency_protocol: Coherency protocol. Default is AMBA_COHERENCY_NONE */
 	u8 coherency_protocol;
 
+	/** @dt_config: Parsed per-RG device-tree configuration */
+	struct panthor_system_rg_dt_config dt_config[AM_MAX_RG_COUNT];
+
 	/** @probed: flag to indicate probe is completed */
 	atomic_t probed;
 };
@@ -177,86 +212,221 @@ static void panthor_system_clk_suspend(struct panthor_system *sdev)
 	clk_disable_unprepare(sdev->clk);
 }
 
-static int __panthor_system_reset(struct panthor_system *sdev, u32 cmd)
+static int panthor_system_rg_config_parse(struct panthor_system *sdev,
+					  struct fwnode_handle *node,
+					  u8 rg_id)
 {
-	u64 val;
+	struct device *dev = sdev->dev;
+	struct panthor_system_rg_dt_config *config;
+	const u8 rg_count = panthor_am_resource_group_count(&sdev->am_info);
+	int ret;
 
-	/* Clear stale RESET_COMPLETED IRQs before issuing reset */
-	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
+	if (rg_id >= rg_count)
+		return dev_err_probe(dev, -EINVAL, "RG %u >= %u not supported",
+				     rg_id, rg_count);
 
-	gpu_write(sdev->iomem, AM_SYS_COMMAND, cmd);
+	config = &sdev->dt_config[rg_id];
 
-	return read_poll_timeout(gpu_read64, val,
-				 (val & AM_SYS_IRQ_RESET_COMPLETED),
-				 AM_SYS_RESET_SLEEP_US, AM_RESET_TIMEOUT_US, false,
-				 sdev->iomem, AM_SYS_IRQ_RAWSTAT);
+	if (fwnode_property_present(node, DT_WRITE_NO_SNOOP))
+		config->write_no_snoop_full = true;
+
+	if (fwnode_property_present(node, DT_PBHA_PROPAGATE_MASK)) {
+		ret = fwnode_property_read_u32(node, DT_PBHA_PROPAGATE_MASK,
+					       &config->pbha_mask);
+		if (ret)
+			return ret;
+	}
+
+	if (fwnode_property_present(node, DT_L2C_HASH_VALUES)) {
+		ret = fwnode_property_read_u32_array(node, DT_L2C_HASH_VALUES,
+						     config->l2c_slice_hash,
+						     L2C_SLICE_HASH_COUNT);
+		if (ret)
+			return ret;
+
+		config->l2c_slice_hash_enable = true;
+	}
+
+	return 0;
 }
 
-static int panthor_system_reset(struct panthor_system *sdev)
+static int panthor_system_dt_assignments_parse(struct panthor_system *sdev)
 {
+	struct device *dev = sdev->dev;
+	u8 seen_rgs = 0;
 	int ret;
 
-	ret = __panthor_system_reset(sdev, AM_SYS_CMD_SOFT_RESET);
-	if (ret) {
-		dev_err(sdev->dev, "SOFT_RESET failed, attempting HARD_RESET");
+	if (!device_property_present(dev, DT_ASSIGNMENTS))
+		return 0;
 
-		ret = __panthor_system_reset(sdev, AM_SYS_CMD_HARD_RESET);
+	for (int i = 0; ; i++) {
+		struct fwnode_handle *node __free(fwnode_handle) = NULL;
+		struct fwnode_reference_args ref;
+		u8 rg_id;
+
+		ret = fwnode_property_get_reference_args(
+			dev_fwnode(dev), DT_ASSIGNMENTS, NULL, 1, i, &ref);
 		if (ret) {
-			dev_err(sdev->dev, "HARD_RESET failed");
-			return -EIO;
+			/* Dense list. If we hit -ENOENT, we assume end of list */
+			if (ret == -ENOENT)
+				break;
+
+			return ret;
 		}
+
+		node = ref.fwnode;
+
+		if (!node || ref.nargs != 1 || ref.args[0] >= AM_MAX_RG_COUNT)
+			return dev_err_probe(dev, -EINVAL, "Malformed %s", DT_ASSIGNMENTS);
+
+		rg_id = ref.args[0];
+		if (seen_rgs & BIT(rg_id))
+			return dev_err_probe(dev, -EINVAL, "Duplicate RG%u entry", rg_id);
+
+		ret = panthor_system_rg_config_parse(sdev, node, rg_id);
+		if (ret)
+			return ret;
+
+		seen_rgs |= BIT(rg_id);
 	}
 
-	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
+	return 0;
+}
+
+static int panthor_system_dt_assignments_validate(struct panthor_system *sdev)
+{
+	struct device *dev = sdev->dev;
+	const u8 rg_count = panthor_am_resource_group_count(&sdev->am_info);
+
+	for (int i = 0; i < rg_count; i++) {
+		struct panthor_system_rg_dt_config *dt = &sdev->dt_config[i];
+
+		if (!FIELD_FIT(L2_CONFIG_PBHA_HWU_MASK, dt->pbha_mask))
+			return dev_err_probe(dev, -EINVAL,
+					     "Invalid propagate bits: 0x%x",
+					     dt->pbha_mask);
+	}
 
 	return 0;
 }
 
-static void panthor_system_coherency_init(struct panthor_system *sdev)
+static int panthor_system_device_tree_init(struct panthor_system *sdev)
 {
-	sdev->coherency_protocol = AMBA_COHERENCY_NONE;
+	int ret;
+
+	ret = panthor_system_dt_assignments_parse(sdev);
+	if (ret)
+		return ret;
+
+	ret = panthor_system_dt_assignments_validate(sdev);
+	if (ret)
+		return ret;
 
+	sdev->coherency_protocol = AMBA_COHERENCY_NONE;
 	if (of_dma_is_coherent(sdev->dev->of_node))
 		sdev->coherency_protocol = AMBA_COHERENCY_ACE_LITE;
+
+	return 0;
 }
 
-static int panthor_system_rg_coherency_set(struct panthor_system *sdev, u8 rg_id)
+static int panthor_system_amba_set(struct panthor_system *sdev, u8 rg_id)
 {
+	struct panthor_system_rg_dt_config *cfg = &sdev->dt_config[rg_id];
 	const u32 base = panthor_system_config_base(sdev, rg_id);
-	u32 reg_val = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
-	u32 new_val;
+	u32 amba_enable = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
+	u32 readback = 0;
 
-	AMBA_COHERENCY_PROTOCOL_SET(&reg_val, sdev->coherency_protocol);
+	AMBA_COHERENCY_PROTOCOL_SET(&amba_enable, sdev->coherency_protocol);
+	FIELD_MODIFY(AMBA_SHAREABLE_CACHE_SUPPORT, &amba_enable, cfg->write_no_snoop_full);
 
-	gpu_write(sdev->iomem, base + AM_SYS_AMBA_ENABLE, reg_val);
+	gpu_write(sdev->iomem, base + AM_SYS_AMBA_ENABLE, amba_enable);
 
-	/* read-back to check if value is accepted */
-	new_val = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
-	if (AMBA_COHERENCY_PROTOCOL_GET(new_val) != sdev->coherency_protocol) {
+	readback = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
+	if (amba_enable != readback) {
 		dev_err(sdev->dev,
-			"Coherency protocol (%u) not supported by device (%u)",
-			sdev->coherency_protocol,
-			(u8)AMBA_COHERENCY_PROTOCOL_GET(new_val));
+			"AMBA configuration (0x%x) not supported (0x%x)",
+			amba_enable, readback);
 		return -EINVAL;
 	}
 
 	return 0;
 }
 
-static int panthor_system_coherency_set(struct panthor_system *sdev)
+static void panthor_system_l2_hash_set(struct panthor_system *sdev, u8 rg_id)
+{
+	struct panthor_system_rg_dt_config *cfg = &sdev->dt_config[rg_id];
+	const u32 base = panthor_system_config_base(sdev, rg_id);
+
+	for (int i = 0; i < L2C_SLICE_HASH_COUNT; i++) {
+		gpu_write(sdev->iomem, base + L2C_SLICE_HASH(i),
+			  cfg->l2c_slice_hash[i]);
+	}
+}
+
+static void panthor_system_l2_config_set(struct panthor_system *sdev, u8 rg_id)
+{
+	struct panthor_system_rg_dt_config *cfg = &sdev->dt_config[rg_id];
+	const u32 base = panthor_system_config_base(sdev, rg_id);
+	u32 l2_config = gpu_read(sdev->iomem, base + L2_CONFIG);
+
+	L2_CONFIG_PBHA_HWU_SET(&l2_config, cfg->pbha_mask);
+	FIELD_MODIFY(L2C_SLICE_HASH_ENABLE, &l2_config, cfg->l2c_slice_hash_enable);
+
+	gpu_write(sdev->iomem, base + L2_CONFIG, l2_config);
+}
+
+static int panthor_system_hw_init(struct panthor_system *sdev)
 {
 	const u8 rg_count = panthor_am_resource_group_count(&sdev->am_info);
+	int ret;
 
 	for (u8 rg_id = 0; rg_id < rg_count; rg_id++) {
-		int ret = panthor_system_rg_coherency_set(sdev, rg_id);
-
+		ret = panthor_system_amba_set(sdev, rg_id);
 		if (ret)
 			return ret;
+
+		panthor_system_l2_hash_set(sdev, rg_id);
+		panthor_system_l2_config_set(sdev, rg_id);
 	}
 
 	return 0;
 }
 
+static int __panthor_system_reset(struct panthor_system *sdev, u32 cmd)
+{
+	u64 val;
+
+	/* Clear stale RESET_COMPLETED IRQs before issuing reset */
+	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
+
+	gpu_write(sdev->iomem, AM_SYS_COMMAND, cmd);
+
+	return read_poll_timeout(gpu_read64, val,
+				 (val & AM_SYS_IRQ_RESET_COMPLETED),
+				 AM_SYS_RESET_SLEEP_US, AM_RESET_TIMEOUT_US, false,
+				 sdev->iomem, AM_SYS_IRQ_RAWSTAT);
+}
+
+static int panthor_system_reset(struct panthor_system *sdev)
+{
+	int ret;
+
+	ret = __panthor_system_reset(sdev, AM_SYS_CMD_SOFT_RESET);
+	if (ret) {
+		dev_err(sdev->dev, "SOFT_RESET failed, attempting HARD_RESET");
+
+		ret = __panthor_system_reset(sdev, AM_SYS_CMD_HARD_RESET);
+		if (ret) {
+			dev_err(sdev->dev, "HARD_RESET failed");
+			return -EIO;
+		}
+	}
+
+	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
+
+	return panthor_system_hw_init(sdev);
+}
+
 static int panthor_system_suspend(struct device *dev)
 {
 	struct panthor_system *sdev = dev_get_drvdata(dev);
@@ -292,7 +462,7 @@ static int panthor_system_resume(struct device *dev)
 		goto err_regulator_suspend;
 
 	if (atomic_read(&sdev->probed)) {
-		ret = panthor_system_coherency_set(sdev);
+		ret = panthor_system_hw_init(sdev);
 		if (ret)
 			goto err_clk_suspend;
 	}
@@ -355,8 +525,6 @@ static int panthor_system_probe(struct platform_device *pdev)
 
 	dev_set_drvdata(dev, sdev);
 
-	panthor_system_coherency_init(sdev);
-
 	pm_runtime_enable(dev);
 
 	ret = pm_runtime_resume_and_get(dev);
@@ -379,15 +547,17 @@ static int panthor_system_probe(struct platform_device *pdev)
 		goto err_rpm_put;
 	}
 
-	ret = panthor_system_reset(sdev);
+	ret = panthor_system_device_tree_init(sdev);
 	if (ret) {
-		dev_err(dev, "Failed to reset GPU");
+		dev_err(dev, "Failed to parse device-tree properties");
 		goto err_rpm_put;
 	}
 
-	ret = panthor_system_coherency_set(sdev);
-	if (ret)
+	ret = panthor_system_reset(sdev);
+	if (ret) {
+		dev_err(dev, "Failed to reset GPU");
 		goto err_rpm_put;
+	}
 
 	/* Probe any child devices */
 	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
-- 
2.43.0

