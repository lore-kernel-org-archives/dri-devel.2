Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75A5606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EOHscmmM;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=EOHscmmM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17049112445;
	Wed,  9 Dec 2026 16:17:38 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11011051.outbound.protection.outlook.com [52.101.70.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47E9D112445
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:27 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=uNeJ06P3Q2FmTUEqKWSquqKE0nzCifD0N9MVggP8lDxDHAgYBP/ejyMqaKG2a72ReWNh+DD5CltYrhcEuV0WuKDjLHZPqHvP6NhTGYHCzsKhfVtUdbwh0ruZ0qkc4S1X4rJH0KmUf+ahhR0tUiDVxMx6Madu9WJDbgd8CsSKwO7r/PgVPn3Sxsoe8Wx/owXtnegnCTC0MtPaPSeoHSSF/D/NWiWEjTq0QXEiG4vIS3BcCxKAlkn8K5SwECtzFuwdAXmO6L9oHa1OqrHYl/rH4Cp0/pxLGzhpbzt1RvJxihFuAVHj17xtOMaV5yhXBbMKPfgowhQFx2s7KPjoMn6WSA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wj1K7mSmvGcw+OvOT4U0Cm7e2UW7YuiKDddwSeT4tKU=;
 b=SSl7JnLto3HRdHVwvQIblwRGOuRiMJsvCch0VhTn9HRDCD5PcLrWTJGqfVBEESgfUnSmJ6XLSGUW8NgE3nJ2Q9cMbiCpykgQYu9T+RWwWn3H9g4+0k2W+KFUe3rmJjBo9c0kIX0GuW1gCFq1cHSSL2rAbQHmB4r5taoEDZOY7/lsjusTbp5gNva7WydMIOzVo8Cr30xnsxr0ZzMcWPQcM04smolWNEZjHDT21RkdlzLz9FVONcJ7mX97msLOH4DACeSjmWi5oDtF0+Bnbo4a+DbN29bZxPHZwi1twvgDWk2KTO0zcZ5pE+UCMGO8THh/ojCTBSzc17eaDaEXCcUiWg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wj1K7mSmvGcw+OvOT4U0Cm7e2UW7YuiKDddwSeT4tKU=;
 b=EOHscmmMaH9T86Y5EXJtfhKp+kA5e9VOqSMnzuwEw2bHImin+7nWEu0lj4hjRlxp6VzycbT83jZ97VLKVu5HwChsB8OW4B9hrfC3BDR97AMKg/isPgon1OwV9cX7zVg17twsUlnQEZmANrvkhzAeZ6q7E8C8qMvVrp0K23U/5H8=
Received: from DUZP250CA0017.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:5ba::23)
 by DB4PR08MB7960.eurprd08.prod.outlook.com (2603:10a6:10:38d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:17:17 +0000
Received: from MA3PEPF00000408.eurprd04.prod.outlook.com
 (2603:10a6:10:5ba:cafe::9f) by DUZP250CA0017.outlook.office365.com
 (2603:10a6:10:5ba::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:17:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MA3PEPF00000408.mail.protection.outlook.com (10.167.241.153) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Wed, 9 Dec 2026 16:17:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q6gzSlrczobOjpxkmeLclCUiIUb8PZ60DS68LPzT/KDwwYbcYxq3Kwm5L4YdkfLsqtwx190QWi3XcwYyy47yRjc0D64ukULICX17zoEeN2xJ213FYCHXB42IVrm/Xfq9ku8ZSXgx/qefJBwHYREZv9m7p+GUsUFBtASq8oXzFUNq6nn58XdX6HEFVwskwnaObminrzWcOnomD9aOJlGzoN5Evm29LLKLyz61CJ5+M8jATUOHe6ierTiBYFHnmXhzAwwALqYvSmt8Qk0UaoGT15cAHeUBKFZqb9ZHl2CtObnsNkDcEgxHPDQ4BrvV3Gax9JOmvOR2efkwSLZBm5/9Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wj1K7mSmvGcw+OvOT4U0Cm7e2UW7YuiKDddwSeT4tKU=;
 b=dEArTFt3BGmLXhcVvqtHr28ViIfgDB19wvuFc57BroakgTh0EjTkJvODIoHJwbm9IR9qAU7+SFjNfw1C11cEwMaIhFHGd77SOe/i/6dIQ7ooo7gg7G1JUdJVQIlcn6EBr0IQq2tCJhFHjAyDIoDEuq4kJwBAADl+Y4h39VLb9qS2W+hPRq0wmQ/WVFy0VhT6nNQqXZDrnj2b+h5vG55QkQ7ttv/zTOD6gGO0H7F/M6r41ruAKnbSJspctd0ApPCjL/8cyHqKHr4A2Qlctfs9yxcoJ2+QA2/Fweg667vKu+EWjg4GQu1UtG+tQUWm1VvIrFv4kYQsl4C8VIhTTMvEMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wj1K7mSmvGcw+OvOT4U0Cm7e2UW7YuiKDddwSeT4tKU=;
 b=EOHscmmMaH9T86Y5EXJtfhKp+kA5e9VOqSMnzuwEw2bHImin+7nWEu0lj4hjRlxp6VzycbT83jZ97VLKVu5HwChsB8OW4B9hrfC3BDR97AMKg/isPgon1OwV9cX7zVg17twsUlnQEZmANrvkhzAeZ6q7E8C8qMvVrp0K23U/5H8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by PAVPR08MB9842.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:44 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:44 +0000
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
Subject: [PATCH v3 16/17] drm/panthor: Prevent missed post-yield cleanup due
 to reset
Date: Wed,  9 Dec 2026 16:15:08 +0000
Message-ID: <20261209161518.3540772-17-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0163.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:312::7) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|PAVPR08MB9842:EE_|MA3PEPF00000408:EE_|DB4PR08MB7960:EE_
client-request-id: 74c06022-da09-456a-8674-1ff14cf4c242
request-id: 10e1163a-3451-4cad-a58d-08df560fd0df
X-MS-Office365-Filtering-Correlation-Id: 049afae9-ea57-42ed-7953-08df560fe494
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|10067099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: Aht2EKpazgv2KSE3zMkZ3NwJK2us2DsKO13hJHB58ipWZRVQvaR9Py+q3FeGcdzfvFaxUI+DWohq2Xa4Atq2KWvkmCRLT0T4AUDcQsqeRJSWRNf/XCLV06QqMutJci10q+rY3CHsXStzx/AkNYGiVLBHxTXpBVxUSD9ntCAAgwQo7rH8Yf3dt9llN+X8+GsZzmIRs6sgOoPUJm0NdfXEHXuP3afqqdPu1hqC31pAnkSvE9AMyl72u04/x21Uu6ft127IU8gVU8W0WMfP/on6eGI6JcPfJ6aWSyWBTIgoVsDILrNzAlYyFdyAEpqPT8zZ6AEkOm0w0gQOkomVpmPYzkOkvLsbXqS1cduSjy5mow9xu8xglyWHsOOFVm2S7zSah4ggLzcGnYiQ4RhQUdaMv40Ic2qGEvve6R5k8H63lOXOjeLEkdiaYK5Ef9HIDD3r1qNweYMgyve3EpPSX5Fz7dI9Fww4qkpTLlddcottJ7wkSLpJr+MVkLjkYAhR8uobytaTDLHTc1euiuwJBdubfAdnH30XnALtQhbRSZLUHGdu3yDi/SzdZ2v8agu2pwzq5eVMlumqBCfv+HORF6hXxYgmoCsA9jcUw+9IhKsdLgRYvrNUZdY4lN7QFc3Hz3EMUzmwM0S/T0e31nfqPK/vxn9c1LcaqQZSi5GKP/S+CbU=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: PuaWdRVBzByQGQU/Ox96PZoNJ7BgltptWv3GajDag/covNxhgZ8shezCq1ImeWjbmn5ElybivJJcybFrnbfBOINsyR1T5cmfaCAA1TLYZqmZRZS5PEbWwVhI9K78m1swMTsczNrrlG0xxb8PaKb/QVoJXj2sZHJeVoH+vT/ULpWiV5Z52LstssY2TkUoVVJhjOf+JaXnYChjRPK0fxf3e/nt/+HVflNEV9eUFenG802fg1q1bqtyeqUXNDnska5D/zT28pJp9cq7zjZbZ4pZkFRZY+wh0xYa4idpX3lrbeoTCdYMSrOHehf0fcg9rf4V7kBk0rv4zQlDLDwmaAZ4gQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9842
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MA3PEPF00000408.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 10e1163a-3451-4cad-a58d-08df560fd0df
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|82310400026|1800799024|36860700016|376014|35042699022|11063799006|18002099003|56012099006|6133799003|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: EBmWejnjPPyKantahi9YB5uo4bNiQ53SQvGNU+3lCmrLnrvE3HFW7VzUIGqfMxt/I3ZDx1X9rChcRrnzC1rq0YA48lz1GA8wpNz2Wii+FsxENbpOPcdsu8cAVGfQMkvK5kGQzk5fbOTKkpBcrv/IAqPmWkbn2K7M/alQ/e+3+v+PY9vmeuv1zMa+nlZtoGCfTsy+Kg9r6K+OYigNOmI09P0xRutM0tYm5p0L+4MKkqyyKYmpedwPrve28joB+GOBLQZWpW4bQwFeJfOzEDwPQ7/y2fJAPS+INBhcMOrmd7sgs6sqElqWpqYxcWYNwJiz4v2eOlsY3W/5b0mMzkBHgWMV4TwunLOum7DKE/eZ7pUSqf9ajsTqHTRDtK7YxCBXLQPDG8P/7sBMDlG0FdWL7zSXFGCwNbGjwtgvGj3ELCy1ljnHE76EkTanTFF98ihafRP+AAyTui22POoKIB2vv4YpJebuoqEqx3Pscrsw90VbtDaPA5kBdHc0VnE9iPFEtRM5H6FbX9IwC0ehd5adMgo7/i9iMJFamgXa199ZOe41ucAV0D64kZcgaeorDh3vEkhf/+AAQkDcEkmVUocc3QH3GEAmTezQsdKwLnqTnrOIq+BP5Uj7feUXIa1faiFjJbEMVBORxGveTOoFAagTym6pUZvtKsAjMS4VgnoQnoftZ1b+8ippJ94AY9CU/ad7bmDmYRJA1mHZ7RZOd56SYg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(82310400026)(1800799024)(36860700016)(376014)(35042699022)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tZu9gLS6WDEutYbePUZmwYZ/sudDI+R/MfhThFxlTFyWUZPNnsFPcadpMi6wCd2WkkXmFBCwPIhh0U6RRHIFN8sA4QJfs7C5NgSfh2/Y4hL/yEGoZV8kn+eMV669TfA7XFxKnCvHnd3ug3mRfaJCEkPqZDkAs91BV/+nqSF/b7XGBk0q4SwMQ9vME0uaQXmH7teC3INxzJkbGzKiQBtrMl03q2pZE6TIRnC6BletjqILThmvTTMTZuqbSgcgZmdosB7NJxFXECYG/RdnlM9eJFvzkTSqw0ocPNw6l5LNG1ZMCcgcyVgLEft7MHEXjcB18jRbxUxkMZXO7cxGsuPjVceUT4j2ZnoLtw+3z4QNVUEj02FVneFP+lPWVGGsqmNdxnahqcNzgNj2gjkTL+Tn9IplMoHnhamJt9bS7rBSIObOHqU4RvCZ4cRdAV1BMmtT
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:16.7510 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 049afae9-ea57-42ed-7953-08df560fe494
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000408.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR08MB7960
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

GPU resets can generate access-window events that trigger normal
post-yield cleanup. Firmware can also yield GPU access during reset.

Add a RESET_ACTIVE access-window state. Enter this state only from
GPU_GRANTED. Ignore window-open and window-close events while reset
is active. Use the hardware window status to check GPU access
during reset.

After reset, schedule post-yield cleanup if the hardware window
is closed.

Abort reset preparation when the access window is not GPU_GRANTED.
Suppress firmware restart errors when GPU access has been lost.

Clear pending PWR_IRQ_RESET_COMPLETED flags on resume to prevent
blocking future legitimate resets from executing.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Return state transition outcome from panthor_aw_pre_reset to allow
  reset worker to bail the reset early.
- Make unplug decision due to reset failure before drm_dev_exit()
- Make panthor_aw_has_gpu-access check HW window status if in
  RESET_ACTIVE state to allow waiters to bail during reset if WINDOW was
  closed.
- Defensively clear PWR_IRQ_RESET_COMPLETED on resume to prevent state
  de-sync.

 drivers/gpu/drm/panthor/panthor_aw.c     | 50 +++++++++++++++++++++++-
 drivers/gpu/drm/panthor/panthor_aw.h     |  7 ++++
 drivers/gpu/drm/panthor/panthor_device.c | 13 ++++++
 drivers/gpu/drm/panthor/panthor_pwr.c    |  7 ++++
 4 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panthor/panthor_aw.c
index 204ac4d4ffd15..7227be300647f 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.c
+++ b/drivers/gpu/drm/panthor/panthor_aw.c
@@ -280,6 +280,9 @@ static void panthor_aw_handle_window_closed(struct panthor_aw *aw)
 		return;
 
 	switch (atomic_read(&aw->state)) {
+	case PANTHOR_AW_STATE_RESET_ACTIVE:
+		/* Ignore this WINDOW_CLOSED as part of reset operation. */
+		return;
 	case PANTHOR_AW_STATE_GPU_GRANTED:
 		panthor_aw_schedule_post_yield_work(aw);
 		break;
@@ -307,6 +310,9 @@ static void panthor_aw_handle_window_opened(struct panthor_aw *aw)
 		return;
 
 	switch (atomic_read(&aw->state)) {
+	case PANTHOR_AW_STATE_RESET_ACTIVE:
+		/* Ignore this WINDOW_OPENED as part of reset operation. */
+		return;
 	case PANTHOR_AW_STATE_GPU_GRANTED:
 	case PANTHOR_AW_STATE_SUSPEND_PENDING:
 	case PANTHOR_AW_STATE_INIT:
@@ -393,6 +399,7 @@ static int panthor_aw_request(struct panthor_aw *aw)
 		switch (state) {
 		case PANTHOR_AW_STATE_GPU_GRANTED:
 			return 0;
+		case PANTHOR_AW_STATE_RESET_ACTIVE:
 		case PANTHOR_AW_STATE_SUSPEND_PENDING:
 			return -EAGAIN;
 		case PANTHOR_AW_STATE_INIT:
@@ -654,5 +661,46 @@ bool panthor_aw_has_gpu_access(struct panthor_device *ptdev)
 	if (!ptdev->aw)
 		return true;
 
-	return (atomic_read(&ptdev->aw->state) == PANTHOR_AW_STATE_GPU_GRANTED);
+	switch (atomic_read(&ptdev->aw->state)) {
+	case PANTHOR_AW_STATE_GPU_GRANTED:
+		return true;
+	case PANTHOR_AW_STATE_RESET_ACTIVE:
+		return panthor_aw_is_open(ptdev->aw);
+	default:
+		break;
+	}
+
+	return false;
+}
+
+int panthor_aw_pre_reset(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+
+	if (!aw)
+		return 0;
+
+	guard(spinlock_irqsave)(&aw->lock);
+
+	if (!panthor_aw_state_try_set(ptdev->aw, PANTHOR_AW_STATE_GPU_GRANTED,
+				      PANTHOR_AW_STATE_RESET_ACTIVE))
+		return -EAGAIN;
+
+	return 0;
+}
+
+void panthor_aw_post_reset(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+
+	if (!aw)
+		return;
+
+	guard(spinlock_irqsave)(&aw->lock);
+
+	panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_RESET_ACTIVE,
+				 PANTHOR_AW_STATE_GPU_GRANTED);
+
+	if (!panthor_aw_is_open(aw))
+		panthor_aw_schedule_post_yield_work(aw);
 }
diff --git a/drivers/gpu/drm/panthor/panthor_aw.h b/drivers/gpu/drm/panthor/panthor_aw.h
index 29b32f3d810fd..dde9c8e8742ff 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.h
+++ b/drivers/gpu/drm/panthor/panthor_aw.h
@@ -24,6 +24,9 @@ enum panthor_aw_state {
 	/** @PANTHOR_AW_STATE_GPU_GRANTED: AW is granted GPU access. */
 	PANTHOR_AW_STATE_GPU_GRANTED,
 
+	/** @PANTHOR_AW_STATE_RESET_ACTIVE: AW is being reset. */
+	PANTHOR_AW_STATE_RESET_ACTIVE,
+
 	/** @PANTHOR_AW_STATE_YIELDING: Stopped GPU access, pending close. */
 	PANTHOR_AW_STATE_YIELDING,
 
@@ -47,4 +50,8 @@ int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev);
 
 bool panthor_aw_has_gpu_access(struct panthor_device *ptdev);
 
+int panthor_aw_pre_reset(struct panthor_device *ptdev);
+
+void panthor_aw_post_reset(struct panthor_device *ptdev);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index f8549a1baef80..9257ef02acfd7 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -140,14 +140,27 @@ static void panthor_device_reset_work(struct work_struct *work)
 		return;
 
 	panthor_sched_pre_reset(ptdev);
+	if (panthor_aw_pre_reset(ptdev) == -EAGAIN) {
+		atomic_set(&ptdev->reset.pending, 0);
+		panthor_sched_post_reset(ptdev, false);
+		goto out_dev_exit;
+	}
 	panthor_fw_pre_reset(ptdev, true);
 	panthor_mmu_pre_reset(ptdev);
+
 	panthor_hw_soft_reset(ptdev);
+
 	panthor_hw_l2_power_on(ptdev);
 	panthor_mmu_post_reset(ptdev);
 	ret = panthor_fw_post_reset(ptdev);
+	if (ret && !panthor_aw_has_gpu_access(ptdev))
+		ret = 0;
+
+	panthor_aw_post_reset(ptdev);
 	atomic_set(&ptdev->reset.pending, 0);
 	panthor_sched_post_reset(ptdev, ret != 0);
+
+out_dev_exit:
 	drm_dev_exit(cookie);
 
 	if (ret) {
diff --git a/drivers/gpu/drm/panthor/panthor_pwr.c b/drivers/gpu/drm/panthor/panthor_pwr.c
index 66a2c54b070dc..eef400c4bc6fb 100644
--- a/drivers/gpu/drm/panthor/panthor_pwr.c
+++ b/drivers/gpu/drm/panthor/panthor_pwr.c
@@ -113,6 +113,9 @@ static int panthor_pwr_reset(struct panthor_device *ptdev, u32 reset_cmd)
 		if (reset_pending(ptdev)) {
 			drm_WARN(&ptdev->base, 1, "Reset already pending");
 		} else {
+			if (!panthor_aw_has_gpu_access(ptdev))
+				return 0;
+
 			ptdev->pwr->pending_reqs |= PWR_IRQ_RESET_COMPLETED;
 			gpu_write(pwr->irq.iomem, INT_CLEAR, PWR_IRQ_RESET_COMPLETED);
 			panthor_pwr_write_command(ptdev, reset_cmd, 0);
@@ -622,5 +625,9 @@ void panthor_pwr_resume(struct panthor_device *ptdev)
 	if (!ptdev->pwr)
 		return;
 
+	/* clear any pending resets on resume to prevent blocking future resets */
+	scoped_guard(spinlock_irqsave, &ptdev->pwr->reqs_lock)
+		ptdev->pwr->pending_reqs &= ~PWR_IRQ_RESET_COMPLETED;
+
 	panthor_irq_resume(&ptdev->pwr->irq);
 }
-- 
2.43.0

