Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6A8606A685
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GMv/SiJE;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GMv/SiJE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DAD011244A;
	Wed,  9 Dec 2026 16:17:40 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11011018.outbound.protection.outlook.com [52.101.70.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A89D8112418
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:18 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=EsU5CZ2Z1OwUgkuAWnzyP/S/YdMm/+T5SuL17KtwDh8M5oTB+ovnOAQAU/nXulnbe/EwNyRVGwazKpnihrlszmkg7xkjSa0k5KAe/aQhueoQFCradUnLZTn2/O2Am60gFnukPRO7gkmDMGtFTiWGsZmGhgXmTgeOw5Pf5mhtZQ65pTyzW6fCQOocW38VIoXWedwq34GFB0F0BeW/JEbsn6JlbIv0zUaiNVt66gnTrX4t17owa31b249QkmqI2jnFldEb/dPH2Zy4WBozodhy+6f9d7yYztNu/st1tro2fFXkBucFUpn0pac89HerFra3ArD7kSYhum9G70Eh1/26Bg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bug6yaM+sqO0cYpfrmkDqSeI0RdlJRnT9swKxHgSCQ8=;
 b=FoD3tE0XyI4TLU56gSiYgZLQfmWYynhEDyXzv6gZu61gh/lRZj+gbKp5hhRhm6TGDHn835X5Z+YNkyN7IIsCywlT59yr1r5AMc1Wpzd+ZqQwE1JXIvZ/+8ipins2eBn8ScVq8UtjcOqNkr3OzCHltmxLSsrA4nB1xDnshO24Ag+zQ3K5v2iJFqUvF7uP6migrL+njy3f+athyObI4X2x3igp3Uv1q/w5HhOHKum3HjkBkcYGbV6wFXg1+mM2dMT165lRKHnMGWby9ETCXHinbR9QFFTJZcOpvOuFu/DEzL9hTOKSJYFR8kETaZeyt0FTdaAMWaL1p7gYmus5VmTwLg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bug6yaM+sqO0cYpfrmkDqSeI0RdlJRnT9swKxHgSCQ8=;
 b=GMv/SiJE3Xwz1TYn+H2nSauxY9c0qoEtHpPgh1IWlD1SxaBjnQoUTSgkIXhVHpAX5i0Qrs/mgUKbyESH0X3alAdbmVmV40rETvhJBdv46v6D2pzXYrySdj069fAGbNicHSgB80kLig4WzQIzv+Fc3TLkfxdJmjPcx08SAfvxnRA=
Received: from PA7P264CA0246.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:371::13)
 by MI9PR08MB241786.eurprd08.prod.outlook.com (2603:10a6:290:b4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:17:14 +0000
Received: from MI3PEPF00008482.eurprd02.prod.outlook.com
 (2603:10a6:102:371:cafe::75) by PA7P264CA0246.outlook.office365.com
 (2603:10a6:102:371::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:17:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008482.mail.protection.outlook.com (10.167.240.169) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J6P08nJ68fgICmDKAcCjtO9DnfRtK6ye71PGhce+OQI5HWyDz8qspzbYgW2LbFerHIEtM4rV6gIOU39e3YIg7RlSkeLqwRmxZws/39fulKtsBPO3lCBtEudE8hI8pmpWsQOQjnLmQPeXvCKnrjEp2uz25vAwxf93vq4j0xldkyC3S4nnGv5EwCxE0l6Datt/uoRrrOswBya6+dst/5eY/5RRAlfstpT6KrdxXpMuRKbhPJqQ+SAm9D0f9NbUfVyzxkocxekUaR5QFcFb2Jv7jn5EOMGhqkCy0zicvmoCzUGwWbhmCvzfm+6PAYj0hXf1Fb/wKD0vurgxua8tFa0U7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bug6yaM+sqO0cYpfrmkDqSeI0RdlJRnT9swKxHgSCQ8=;
 b=Zenr7n/XNKPCE1Wl23AWrD7iJi3Mf1rKOd4PVnyoldewWVj+PCPB2GZ74yr4F67sPuKvW7/RQOiEKrFed2N2tALT2k7xb33lmYMKvQa1vYQ/7tI/9gAhfEPNcHu/ngF99FlKNdAtTRiwjGaYbjr6XQOPOhUbofy+xlw/jXYPI+4wYsyDXHgToKN8zpgew9E9PrFfSZsA12oEdtI2TExlXEzcctEH/u7cEYXgA8Jw+v8ZuaTZu1tv6Znk3BX9Q/HAiok+V/UZIOZHxnuhvv8pSZqDGiVR7AO3anmovuTKs/uQ9LnZjCX1VPbk43K5Gni826b/b2Q4X5DkQCLseZreNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bug6yaM+sqO0cYpfrmkDqSeI0RdlJRnT9swKxHgSCQ8=;
 b=GMv/SiJE3Xwz1TYn+H2nSauxY9c0qoEtHpPgh1IWlD1SxaBjnQoUTSgkIXhVHpAX5i0Qrs/mgUKbyESH0X3alAdbmVmV40rETvhJBdv46v6D2pzXYrySdj069fAGbNicHSgB80kLig4WzQIzv+Fc3TLkfxdJmjPcx08SAfvxnRA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by DU4PR08MB11080.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:40 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:40 +0000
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
Subject: [PATCH v3 15/17] drm/panthor: Tolerate access-window loss during HW
 waits
Date: Wed,  9 Dec 2026 16:15:07 +0000
Message-ID: <20261209161518.3540772-16-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0343.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::6) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|DU4PR08MB11080:EE_|MI3PEPF00008482:EE_|MI9PR08MB241786:EE_
client-request-id: d6faa850-81fe-48da-be53-b67371818aa8
request-id: e4c90b35-2c49-461f-019c-08df560fcecd
X-MS-Office365-Filtering-Correlation-Id: 6c750040-1843-477b-d8bc-08df560fe2b6
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022075727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info-Original: +UL+RkBV5iL0B/mtDHHSLc3DZVZ9LB49855mTAa5L3XaEYYtvgN5KPVjJFJ6XPUqsL6P0NVErf3IfNwZrGzwOg4HrTse25QkQ8uM/WkLSKwCnhVsMAmP7BrPpui8TAcEkyIxchtT3+F4/NbN9Z75hcbpyPAsSivMamIDRlTtcS0I9uBy7/snUMRz3Wbeer37cFwkMFkytcwE75q1gTy0A2d+Q+54asjMjRrGHhqoktrjmMfPAql3rEy/6YZV2e5A85a46Qfo1WRnGsFQAC7bXgo4LxanIyFZCwV+0JNnmZ+9EjKEnmWtnKCG98CIbupP/hbza4o7N5s7skO+K/LADD8oQSbEFm7XpPiQ5mw/RGAYBppnxNT5xqlXpXNHXpK5YwgiyqEjmZzmKx6KGP+xTH8xJkZSd5MNxk/nt2bSDr+2Uus5VH4XQfBc+XSXUYERJOG6QqZrn9C7wt4t060+Nw07JDHQcHiPWMsD2mTHa10XMQlllG0gl6CNdUajlPlSRpK4jwyycSHuQmjpg9eHcBipDIYVumSZNI6zCyPsLXQdOS+yI9aedakSo+DZbvfkkVZ8aPGD+/YKt4/PDALtwFpWGTUqrFKpC2Flaj1oxZlRbcTuhHDW5bWhCXNQZwhxOLYbbl6QR8Hbj1Kjl9hQDzggPrNtzY1V2B4rowQXT88=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: DjR4/9ema8rKZLskwlcOW6wTV0L4jBuJbAqvPPQP/nZoA08gcIVpIArNPPSgX47nHL9fAu/mZPJG59vr+ATkJmfhFdgkbMC6E8UUgoafAey76iPvQa0Muo1mGwt4LqDQBvsDeiPH2toyhLtCcMv4cnP3WnXd/gfpqXX4rjdVa77KnrEcKmrTRisz1PGzWVo985Ub7cBjeqFO0W6emX0wlEApmxbKvfOx5QZ1Li/3XQPQZAcw25MMyqRU2RzlBIrPhIAwDzCYdXaN5BCXSfBd36Vbe6UwRJ9V4p4R0i9ZJ95T8LtyilrVHQyhzbKSFstjIvXGtfqMWlmwHUbXB/G2Tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR08MB11080
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008482.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: e4c90b35-2c49-461f-019c-08df560fcecd
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|14060799003|35042699022|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261022075727099003|261026121527099003|261021123027099003|261009223027099003|11063799006|6133799003|261021121427099003|3023799007;
X-Microsoft-Antispam-Message-Info: NeleqhK4WyCSrGdoNTYZqxb9fOKWP6cbx6pXeRkBiT/nQDL7Abf8QxIbEyrUg+yFksnxX0OSnyVMkGE94kBOPYDAHpdUETsMNJD7ArPG+OaLLKVpWTrBspMTPCcf97z7cpYbSeqb9Df6fP27QVl7CYaYQQ6eBLI47M1cPCDOpGtRhT27poPiYMXEoBZVzp4sXR/C3ExUoG9lIgxqiWk688S5k8Daxsqfrj2/UMhZGd/agHndxopVHEGWrRg5QnFISkiXeQOh9cc4QElCRGvB1+Ch0MH28/T+iWcb7BTcok9/rCpTdwe8imL5paFtr1NGL8+sqYP9iDqflTwcbdbI728FxMJ47bFW5IVy+IB/aSYVvRi/Hdaz1lhMYjiOLh3c18A3Y0azvicLjnZC2TO9kOEQAek09Bce0l2t0TVOYrOzukje1Cip4F4CkuRhPeJvdKxURSHTuAKiu13s0sJfdcdfE2akqhgGFLZYLMDDqrG5fgmsQRKiuQyrX/h5gBtXgzo8qP/I8p2gsSJlcQQ7iN1XydZcwlqZRBtxXRAEFY+iOXFxCA3vecTLnlEVCozYQ/lUbnQwLPqHkw6xRXIttXiBsu93HqhI4WCxTDtS5opOmQ9iAzAlWZs0YQF+RiL9rqHNBSgwqn/t2cvrd1IBaMNl+6ma5WBg4YpUNFZ2q9rpNO/EpUXdiyNYa4K6NY/DOxmGsj+NAlqTtXS2kc1V4w==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(14060799003)(35042699022)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(261021121427099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /u7uPpgPZUJynDYf5T/QlE0iXiC1lYRjKh9cFBhtzeepEvtlt7mC1VcPZxTSqFMjWYAFURgw/Gx5iOAGMU9Q56IJg4f0K/35UAzn42Wy4JtFKIkeBgH8HHGS10YjizWsQ4oSGpSQh12L3gUJfxKmJ16fuQD6vJWAXlstY4PcPYeRHKd+D6Xt00M3Q5KwYLedWOK7jCD815VABlnPyKr3pt2o836e4HyPNs8wYmWw5DHiPi9dnEBo/VFNYbp9zViDJ4ZPIoFcivrqNos5hNrTswvNixcojX0fLWYnuyDndGUHsnhnKa7cTqp9f0XBs0fDmIcB0AD7LA5XOKnFztec6EjgpzKC2Bgb+zqtnttjun8KXquWXDgIxdbHAHqMd5YXd/rryZ7SgLNYcgv0AngVjA3jtVJId3NlNfU991cc4iFAsObtHVppec5P7GedccKo
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:13.5807 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c750040-1843-477b-d8bc-08df560fe2b6
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008482.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB241786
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

An access window can close while Panthor waits for a cache flush,
power transition or firmware boot. After access loss, these
operations may not report completion.

Add a helper to check whether the access window has GPU access.
Suppress timeout errors in cache-flush and power-control waits
after access loss. Allow firmware boot and MCU halt waits to end
when GPU access is lost.

Wake firmware waiters from the access-window interrupt handler.
Publish the firmware pointer after initializing its wait queue.

Skip scheduler processing of firmware events while GPU access
is unavailable.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Notify FW waitqueue on WINDOW_CLOSED to make waiters re-evaluate
  state instead of waiting until timeout.
- Use smp_store_release() and smp_load_acquire() to ensure waitqueue
  initialization is visible to the AW-close handler before it attempts
  to wake the waitqueue.
- Bail early on MCU halt wait.

 drivers/gpu/drm/panthor/panthor_aw.c    |  9 +++++++++
 drivers/gpu/drm/panthor/panthor_aw.h    |  2 ++
 drivers/gpu/drm/panthor/panthor_fw.c    | 20 +++++++++++++++---
 drivers/gpu/drm/panthor/panthor_fw.h    |  2 ++
 drivers/gpu/drm/panthor/panthor_gpu.c   |  4 +++-
 drivers/gpu/drm/panthor/panthor_pwr.c   | 27 +++++++++++++++++++------
 drivers/gpu/drm/panthor/panthor_sched.c |  3 +++
 7 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panthor/panthor_aw.c
index cd874e3758e49..204ac4d4ffd15 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.c
+++ b/drivers/gpu/drm/panthor/panthor_aw.c
@@ -345,6 +345,7 @@ static irqreturn_t panthor_aw_irq_raw_hander(int irq, void *data)
 	if (status & WINDOW_IRQ_WINDOW_OPENED)
 		panthor_aw_handle_window_opened(aw);
 
+	panthor_fw_notify_waitqueue(ptdev);
 	gpu_write(pirq->iomem, INT_CLEAR, status);
 
 	return IRQ_HANDLED;
@@ -647,3 +648,11 @@ int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev)
 
 	goto again;
 }
+
+bool panthor_aw_has_gpu_access(struct panthor_device *ptdev)
+{
+	if (!ptdev->aw)
+		return true;
+
+	return (atomic_read(&ptdev->aw->state) == PANTHOR_AW_STATE_GPU_GRANTED);
+}
diff --git a/drivers/gpu/drm/panthor/panthor_aw.h b/drivers/gpu/drm/panthor/panthor_aw.h
index d1f43c4ba17e5..29b32f3d810fd 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.h
+++ b/drivers/gpu/drm/panthor/panthor_aw.h
@@ -45,4 +45,6 @@ int panthor_aw_wait_transition_complete(struct panthor_device *ptdev);
 
 int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev);
 
+bool panthor_aw_has_gpu_access(struct panthor_device *ptdev);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index 1449d9a66302e..8643e7bbfc108 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -1140,9 +1140,10 @@ static int panthor_fw_start(struct panthor_device *ptdev)
 	gpu_write(fw->iomem, MCU_CONTROL, MCU_CONTROL_AUTO);
 
 	if (!wait_event_timeout(ptdev->fw->req_waitqueue,
-				ptdev->fw->booted,
+				(ptdev->fw->booted ||
+				 !panthor_aw_has_gpu_access(ptdev)),
 				msecs_to_jiffies(1000))) {
-		if (!ptdev->fw->booted &&
+		if (!ptdev->fw->booted && panthor_aw_has_gpu_access(ptdev) &&
 		    !(gpu_read(fw->irq.iomem, INT_STAT) & JOB_INT_GLOBAL_IF))
 			timedout = true;
 	}
@@ -1180,6 +1181,9 @@ static bool panthor_fw_mcu_halted(struct panthor_device *ptdev)
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	bool halted;
 
+	if (!panthor_aw_has_gpu_access(ptdev))
+		return true;
+
 	halted = gpu_read(ptdev->fw->iomem, MCU_STATUS) == MCU_STATUS_HALT;
 
 	if (panthor_fw_has_glb_state(ptdev))
@@ -1223,6 +1227,16 @@ static void panthor_fw_mcu_set_active(struct panthor_device *ptdev)
 		panthor_fw_update_reqs(glb_iface, req, 0, GLB_HALT);
 }
 
+void panthor_fw_notify_waitqueue(struct panthor_device *ptdev)
+{
+	struct panthor_fw *fw = smp_load_acquire(&ptdev->fw);
+
+	if (!fw)
+		return;
+
+	wake_up_all(&fw->req_waitqueue);
+}
+
 /**
  * panthor_fw_pre_reset() - Call before a reset.
  * @ptdev: Device.
@@ -1501,10 +1515,10 @@ int panthor_fw_init(struct panthor_device *ptdev)
 		return -ENOMEM;
 
 	fw->iomem = ptdev->iomem + ptdev->hw->regs.mcu_control.offset;
-	ptdev->fw = fw;
 	init_waitqueue_head(&fw->req_waitqueue);
 	INIT_LIST_HEAD(&fw->sections);
 	INIT_DELAYED_WORK(&fw->watchdog.ping_work, panthor_fw_ping_work);
+	smp_store_release(&ptdev->fw, fw);
 
 	irq = platform_get_irq_byname(to_platform_device(ptdev->base.dev), "job");
 	if (irq <= 0)
diff --git a/drivers/gpu/drm/panthor/panthor_fw.h b/drivers/gpu/drm/panthor/panthor_fw.h
index a99a9b6f4825c..c1c6fb9b7b7d6 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.h
+++ b/drivers/gpu/drm/panthor/panthor_fw.h
@@ -513,6 +513,8 @@ panthor_fw_alloc_suspend_buf_mem(struct panthor_device *ptdev, size_t size);
 
 struct panthor_vm *panthor_fw_vm(struct panthor_device *ptdev);
 
+void panthor_fw_notify_waitqueue(struct panthor_device *ptdev);
+
 void panthor_fw_pre_reset(struct panthor_device *ptdev, bool on_hang);
 int panthor_fw_post_reset(struct panthor_device *ptdev);
 
diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
index 2e1b00e86cdea..d5666264c1fe6 100644
--- a/drivers/gpu/drm/panthor/panthor_gpu.c
+++ b/drivers/gpu/drm/panthor/panthor_gpu.c
@@ -18,6 +18,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
+#include "panthor_aw.h"
 #include "panthor_device.h"
 #include "panthor_gpu.h"
 #include "panthor_gpu_regs.h"
@@ -377,7 +378,8 @@ int panthor_gpu_flush_caches(struct panthor_device *ptdev,
 				msecs_to_jiffies(100))) {
 		scoped_guard(spinlock, &ptdev->gpu->reqs_lock) {
 			if ((ptdev->gpu->pending_reqs & GPU_IRQ_CLEAN_CACHES_COMPLETED) != 0 &&
-			    !(gpu_read(gpu->irq.iomem, INT_RAWSTAT) & GPU_IRQ_CLEAN_CACHES_COMPLETED))
+			    !(gpu_read(gpu->irq.iomem, INT_RAWSTAT) &
+			      GPU_IRQ_CLEAN_CACHES_COMPLETED) && panthor_aw_has_gpu_access(ptdev))
 				ret = -ETIMEDOUT;
 			else
 				ptdev->gpu->pending_reqs &= ~GPU_IRQ_CLEAN_CACHES_COMPLETED;
diff --git a/drivers/gpu/drm/panthor/panthor_pwr.c b/drivers/gpu/drm/panthor/panthor_pwr.c
index 1cfd4b658c81b..66a2c54b070dc 100644
--- a/drivers/gpu/drm/panthor/panthor_pwr.c
+++ b/drivers/gpu/drm/panthor/panthor_pwr.c
@@ -10,6 +10,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
+#include "panthor_aw.h"
 #include "panthor_device.h"
 #include "panthor_gpu_regs.h"
 #include "panthor_hw.h"
@@ -122,7 +123,8 @@ static int panthor_pwr_reset(struct panthor_device *ptdev, u32 reset_cmd)
 				msecs_to_jiffies(PWR_RESET_TIMEOUT_MS))) {
 		guard(spinlock_irqsave)(&ptdev->pwr->reqs_lock);
 
-		if (reset_pending(ptdev) && !reset_irq_raised(ptdev)) {
+		if (reset_pending(ptdev) && !reset_irq_raised(ptdev) &&
+		    panthor_aw_has_gpu_access(ptdev)) {
 			drm_err(&ptdev->base, "RESET timed out (0x%x)", reset_cmd);
 			return -ETIMEDOUT;
 		}
@@ -279,9 +281,14 @@ static int panthor_pwr_domain_transition(struct panthor_device *ptdev, u32 cmd,
 
 	panthor_pwr_write_command(ptdev, pwr_cmd, mask);
 
-	ret = gpu_read64_poll_timeout(pwr->iomem, ready_reg, val, (mask & val) == expected_val,
+	ret = gpu_read64_poll_timeout(pwr->iomem, ready_reg, val,
+				      ((mask & val) == expected_val ||
+				       !panthor_aw_has_gpu_access(ptdev)),
 				      100, timeout_us);
 	if (ret) {
+		if (!panthor_aw_has_gpu_access(ptdev))
+			return 0;
+
 		drm_err(&ptdev->base,
 			"timeout waiting on %s power domain transition, cmd(0x%x), arg(0x%llx)",
 			get_domain_name(domain), pwr_cmd, mask);
@@ -343,9 +350,13 @@ static int retract_domain(struct panthor_device *ptdev, u32 domain)
 	 * allow-flag will be set with delegated-flag being cleared.
 	 */
 	ret = gpu_read64_poll_timeout(pwr->iomem, PWR_STATUS, val,
-				      ((delegated_mask | allow_mask) & val) == allow_mask, 10,
-				      PWR_TRANSITION_TIMEOUT_US);
+				      (((delegated_mask | allow_mask) & val) == allow_mask ||
+				       !panthor_aw_has_gpu_access(ptdev)),
+				      10, PWR_TRANSITION_TIMEOUT_US);
 	if (ret) {
+		if (!panthor_aw_has_gpu_access(ptdev))
+			return 0;
+
 		drm_err(&ptdev->base, "Retracting %s domain timeout, cmd(0x%x)",
 			get_domain_name(domain), pwr_cmd);
 		return ret;
@@ -400,9 +411,13 @@ static int delegate_domain(struct panthor_device *ptdev, u32 domain)
 	 * allow-flag will be cleared with delegated-flag being set.
 	 */
 	ret = gpu_read64_poll_timeout(pwr->iomem, PWR_STATUS, val,
-				      ((delegated_mask | allow_mask) & val) == delegated_mask,
+				      (((delegated_mask | allow_mask) & val) == delegated_mask ||
+				       !panthor_aw_has_gpu_access(ptdev)),
 				      10, PWR_TRANSITION_TIMEOUT_US);
 	if (ret) {
+		if (!panthor_aw_has_gpu_access(ptdev))
+			return 0;
+
 		drm_err(&ptdev->base, "Delegating %s domain timeout, cmd(0x%x)",
 			get_domain_name(domain), pwr_cmd);
 		return ret;
@@ -542,7 +557,7 @@ void panthor_pwr_l2_power_off(struct panthor_device *ptdev)
 	const bool has_neural = panthor_hw_has_neural(ptdev);
 
 	/* Abort if L2 power off constraints are not satisfied */
-	if (!(pwr_status & l2_allow_mask)) {
+	if (!(pwr_status & l2_allow_mask) && panthor_aw_has_gpu_access(ptdev)) {
 		drm_warn(&ptdev->base, "Power off L2 domain not allowed");
 		return;
 	}
diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index 56ba3cb225661..195929f04a546 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -1887,6 +1887,9 @@ void panthor_sched_report_fw_events(struct panthor_device *ptdev, u32 events)
 
 	guard(spinlock)(&ptdev->scheduler->events_lock);
 
+	if (!panthor_aw_has_gpu_access(ptdev))
+		return;
+
 	if (events & JOB_INT_GLOBAL_IF) {
 		sched_process_global_irq_locked(ptdev);
 		events &= ~JOB_INT_GLOBAL_IF;
-- 
2.43.0

