Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FC1606A332
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:13:07 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A720F10E075;
	Wed,  2 Dec 2026 03:13:06 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022106.outbound.protection.outlook.com [40.107.75.106])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB6F310E075
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:13:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jthEKWzF9oyR8qgSVx2aRwOq94gUYU90dIomy140HgJUy1EIPhC7oLyeFbtVVyauBlV5glAhJs6viYmOQE1uPaAS5KOtfB4//Npi9Mzb9b7g+OmijmyZm0lCPwgyd4txbNnPE2I2BIuBHoK6IN5jfWXDxyVY4UjSXtKm/Dz8dxp/i55u2CPSm9pwP+s9tZCvU2c0G6cxY7F36w6hTYOBQRjOyxu+7cYas7ckbPRaRjtNm71nENgkb8jqi24UsIDHblrvbhz4LdLm/S3P6w/+hLuGc7duI6g3QT/+PlKsXrKizXMlouT7SMQ/3m3g6E+7OdZqdtDaoLIR8uPUjTek5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKyUir+RQW6eOt66PNiGpRmlF6Q8ooFweo2c+IR4H9s=;
 b=wTLFAex1OUJQwCmcd1Se6QRMA1rKcUo78CGlGyw+AtjJRZwHUvDxr2mU57U4CQ+UdLpub9oz0M0bGG+pQTtObX/tcEBJuHnfyFTuBFiig18ndgUa4L8VZ05Zhkr/AygnVDXZh3cqs0zr5ndznScGSxlaMvBHn8eQuvkobI8QgPdtY7s0pkCCiy7MBgJPhn14BA3htMS1DffIagR46tgajcFrqorh0Sk1c2MTt9NeTN80RHx2PRbWzH2QmvRzWMkd+rYbhhFHSehnMxO/qkzSMiq/m+dRr1PxV4pcCnpwUAqxIfnal1zXsGn8f2U99R3FmmgKLZYyFwMaikxo4BHx7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR01CA0133.apcprd01.prod.exchangelabs.com
 (2603:1096:990:54::14) by SEZPR06MB6253.apcprd06.prod.outlook.com
 (2603:1096:101:e6::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:13:01 +0000
Received: from SG1PEPF000082E5.apcprd02.prod.outlook.com
 (2603:1096:990:54:cafe::5c) by JH0PR01CA0133.outlook.office365.com
 (2603:1096:990:54::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 03:13:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E5.mail.protection.outlook.com (10.167.240.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 03:13:00 +0000
Received: from cix (unknown [172.16.64.42])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 8ECA0427EFDC;
 Wed,  2 Dec 2026 11:12:59 +0800 (CST)
Date: Wed, 2 Dec 2026 11:12:58 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, liviu.dudau@arm.com,
 daniel@fooishbar.org
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
 fugang.duan@cixtech.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, p.zabel@pengutronix.de,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 robin.wang@cixtech.com
Subject: Re: [PATCH v3 3/7] dt-bindings: gpu: arm,mali-valhall-csf: Add
 system-cache policies
Message-ID: <aw-MutToRawdkaBX@cix>
References: <20261119123850.2994625-1-cunyuan.liu@cixtech.com>
 <20261119123850.2994625-4-cunyuan.liu@cixtech.com>
 <20261122-greedy-cuddly-hog-06c4ac@quoll> <awUr8JIE8GTgxwL4@cix>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awUr8JIE8GTgxwL4@cix>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E5:EE_|SEZPR06MB6253:EE_
X-MS-Office365-Filtering-Correlation-Id: d5f5d525-870b-4793-17a9-08df50222bfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|7416014|1800799024|82310400026|10067099003|56012099006|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: CpWxSwD3IltNnKazJRFPiEDZhJ3BATnRMU5L1+EEwIZz5rVf6hs2RDugkhShPVVPE7WpqLh4XFcHnvE9ddyBlIdciWEtI/k7wY07ShaYQPOxMYUCQPugp8OPbnFk3K1cgp3EdsmD2f3G1NTdT1qtuZoxe5Eq+0xudzecPYlbgfb2ke1foghiL6DJT5+OriN+Wb7mcfE3OY+MExhJsGOI8Oq3DnqK7y5w4MGPE6NGRIE6gCp9qHIuaIhKtMSnwVJjn72Nxq+DrL0Do7mrga50lSclipjQJkSCgTPJrew65KmSa+MPc6T7zBerJgIMRm4C+HmZn4iZqvcDtl54BXoppdWow5LoknDiY312rSRn4ZRL4CdeerBeuRl28MV2CQTmbikrWXYhXoZHx5gQGRAPBO3cLtfMJa08j3u8Ht78UDGcXSGQvhtJFvcNDV4X3C/IpnD5tKmvMfQIx+VKO+zfH3CBRhAxlmc+QOUbwTjQHtWdPmQdkoZqr+7kJ8/IBFisnFmkH/TpQwIgFSQ5ga/K72ibo3PfckB0TmM+bGFwv4VDBmJCsGIe46ycykRcIdiV3Ek34KFcHCLx6R67/bdHq81fe1VrRXSMjp2Z83HY2gi/Fzw+4h51jZKcHadAabZ5z0f9tpkDfmlXDPOQmmH6YBDa2KETWMilfPRwxQJ4811KqjWxak4TWNtu4MwPUUKbnWU3lsO1ReblKLdFhHS1GA==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(7416014)(1800799024)(82310400026)(10067099003)(56012099006)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1WObLwEoWxvKKnXtzDYHCxINZI7PkKTCa6/TYitiZ5CSVFxi6P4FZ0tGLMG4MOQ8bwGp/KOAcUyqktx+fUaZV6K7r/NT/R47WbEoBcUC/BEWW9UfjRV9GxvcJ0yLg1dT9cvihsabUJiyEhtpr+r93N1puh9qfs/G4YLN4CYltpCPzIhYPNULLNaBO/bPEboK4VkXFVoxAqphVQLgjoC8h6gDBeRE4rVoQhAEAvQEGXCQ0tjdnuWK+ndpX2klL8uLxUrI59oVT0rF0U1GE9gPkGRUUWBLoHHpPtQQkNrVf/C/I3/r5Qja2e7HEZslqr9jcr1z0KUvDOOPByyaroqxvgzvpkqhfOx73kN588ooSIaX/3vFRmFakBfzPEopdlzII+AKQmoF0TCG2wQYbIHJdMseePL81EmouJ6mBR/+4xwk0qQvu8d5BWA3mAV51KRy
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:13:00.5046 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5f5d525-870b-4793-17a9-08df50222bfc
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E5.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6253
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 14:17:21 +0800, Cunyuan Liu wrote:
> Krzysztof, Liviu, Daniel: should I drop arm,sysc-alloc from DT and
> derive the policies from "cix,sky1-mali" in the driver, or keep a
> DT property?

Hi Krzysztof, Liviu, Daniel,

Gentle ping on this question before I prepare v4.

Best regards,
Cunyuan
