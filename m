Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D59606A698
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sKFx7Toh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=sKFx7Toh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2817112444;
	Wed,  9 Dec 2026 16:17:19 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012063.outbound.protection.outlook.com [52.101.66.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F4A6112418
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:08 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=sKPRk9Rn7xffIqVn7x9/K4bKpbzPTdFKG5MMlGvP9Oj6mvXiiAJiJ02tTUVZ+yViZcOMqzz4slOMcszHy9hsjUKMiGiCjpQB3Iw1raGIwCmyCk5vGogeqj2r4mwge0Vh7WBR3PNxV+YIj1Pt+TRlJBdRXjCoZEN9e4k9SZI2w89Tz8bsDfRIQ1gumYITzxvKjNDUvxYyWpEdO5NcR181pfi7z/Y2zsw6Hm8Y46nuqp5aw36EOJuhd2mr4eD+PczqmnLGUigHRqvdh46+NwEKQShQ85ehDr7S8+gcsuY8FCec+xOQcYEQd265IXoubNAcs9/RNML8IV8s7n5B3Iqh5Q==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NVMTeF7EASrsmRHO4v7xlOOyRA3VGE/BJ4MpnvPR78=;
 b=MKqFOMdDB3s3hw5lchtcjwVYUiesT18ztj19KCkiaOSfUXdyhh9OdA4cERG5HnlXDNFgPD66vTqlVOGTaqH9FJS286FJDbVsCTFhg1aG2KOXHimly4xgmDx7xkauhUCw2orKv9XWlfx1ShPGZibt+oU0xDRmLDS4HW1JTyt1BY0ukAGkquT/v5a8frXsXNfjSvT7zEL59+G+JkuA5rPjL4JM8fx77/x/wI3LQG3xmGs5yqpPtxYROhTEYMi2P2XWR3pSk6VB0EbIh6loSOHu+inwbmHMVQoQ+L4jHKCxScmZmLWwgIMjFvpXlPLyWI89O2TH8QHMfT5rP8roa6daCA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NVMTeF7EASrsmRHO4v7xlOOyRA3VGE/BJ4MpnvPR78=;
 b=sKFx7TohuPZy2cpWPNFMon8GiLTAhf3JYBkKXtOaVhbSlYfVftvcu0wSJ1waufjm+pvNyOsV0EoMosvxU5kCvnNyWFErbcSg4MRY0TW5ItOrF2FdwAdzjI/GAm2quN4W+CEvQ6qXS99gBlx2TkNy5ybhDabUZXTEchOlQ3QL7qc=
Received: from VI5PEPF00000921.AUTP296.PROD.OUTLOOK.COM (2603:10a6:808:1::93b)
 by MMZPR08MB630288.eurprd08.prod.outlook.com (2603:10a6:190:5a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 16:17:04 +0000
Received: from MI3PEPF00008481.eurprd02.prod.outlook.com (2603:10a6:298:1::68)
 by VI5PEPF00000921.outlook.office365.com (2603:10a6:808:1::93b) with
 Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Wed, 9 Dec 2026 16:17:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008481.mail.protection.outlook.com (10.167.240.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WF5bu20v9220sawpXf73KbNrSubnkrBT7yb4cyaCKJDWSBRA/r+TAeG3NPHhtg1B1Cr90qP21v454aEEgeb6dgYL1JjHFBST/3phqcnfalEFBZ7XZ4glYHvRojwGU3quhEmpYhrkAPyJpAiQ7+8BrDa0cWnYXNeiE0Sp7GT4abYkV1lo0kObSCbQnxjgQXha42MNFk/5gjEBPdPNUrBGs3fGHYn1YOBQCqfq3GnmiovBQfpDgB5N6ZsyNclAUlwhNCQ+noSLenAeHmW9WLKJdD6WmDD2SATugMocu71A0R8pyQczY4i4uKoxxTHBLo667L4Z9voaTQHPzy+0R8c3GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NVMTeF7EASrsmRHO4v7xlOOyRA3VGE/BJ4MpnvPR78=;
 b=jFOPCYZdeKcfFBN+L+rD4dC9ZmNtLOBQls+KN2nUBI6lsewXS/8uGby2vbXkL7OJXFoRlghxd0vAPtUQjkhsYL67ghFADo7a9ZF7X7syyhPh3oCTRIUF6ju8rDZ8FXbGa1mD43zesvT9hQQUgGoHUUYig5Fd5Z0SwTweWLShOfvd5KESWIIPfx0Hu2wRmN/kILGUNxP7/ef7lH44Kz+YeOiaOZL0pT4xV5QWdNw1O7o+ixzSkqA1caeDcuTauV1ANbxDN4VzBPt3ExxDtZIAOwZF508nmOydDivYY8zclY1ggYQea8wWO4WSkQwtjuKRuuu+V1Ep76UK93CCkjobeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NVMTeF7EASrsmRHO4v7xlOOyRA3VGE/BJ4MpnvPR78=;
 b=sKFx7TohuPZy2cpWPNFMon8GiLTAhf3JYBkKXtOaVhbSlYfVftvcu0wSJ1waufjm+pvNyOsV0EoMosvxU5kCvnNyWFErbcSg4MRY0TW5ItOrF2FdwAdzjI/GAm2quN4W+CEvQ6qXS99gBlx2TkNy5ybhDabUZXTEchOlQ3QL7qc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AS4PR08MB7455.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:28 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:26 +0000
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
Subject: [PATCH v3 11/17] drm/panthor: Add access-window support
Date: Wed,  9 Dec 2026 16:15:03 +0000
Message-ID: <20261209161518.3540772-12-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0240.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:350::20) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|AS4PR08MB7455:EE_|MI3PEPF00008481:EE_|MMZPR08MB630288:EE_
client-request-id: fc22e610-c2b3-467d-808e-4603cefb17da
request-id: cf3b7975-e971-4105-4f27-08df560fc683
X-MS-Office365-Filtering-Correlation-Id: 5c63e989-23eb-4ba5-ae29-08df560fdcaf
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|11063799006|261102123227099003|56012099006|10067099003|22082099003|261009223027099003|18002099003|261009221227099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: tNxTUqOmExCuDRYBdVylN0YLoPDdNSti2so9XkivrzdakxFCb7jUMxcT4mB1ocnwWh+mLEI4OhkyVXhT3morQmrtIO2ConF3tGkuFS6zZWrUlP7C5ODBKZYw6ZBZY14ZjT1Pi4oeGN3FVsqgrhj7xc6+txhTsgCTVTLk7hGn62popVszXglzpEthQpgYRe4IhrLR7ak/vsY/t4awHovfcwhNC8STMiMujvC8W0AyhlrRW61Mc6Gb79rCa+eRo4z62aXy/pbHurP5zG7GFFa0CwGERld6mSHkpzKp/TxjyCdjYpppui8uiT52HUJ/wn4BeZi2VXjyxLqNzcubuvZg7qmIFaq/Ks77lL1CTw0D4p7j6JGdDTVkMkHclOhkMf1WZndoS9wsExWa/N5IkejxR7q/n4GlUruZysBqALvbHnxWDQ5/tdAUKZpv105uVeckZ8Mkn4qA/gaEsL87sglpGkNnFWStG+4ignDwXIqX40ad4flxL9XU518DXFkj+IlaHqN/0Ngz1OM7hxlTBmQUJiiUZnLWGeg+gIFOPZKKiaUDBS0NtaPFvwmKu3IgzrW4gYZG95GqMKYWGz7mkKSkSpj/aJVMVcOEqZJpUjnEwVhlyQG560U5ToGdHRbLerJfFlT84vIlxxq2XgG/cE7J49ktuO57/bLOs401A6a+6yI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(11063799006)(261102123227099003)(56012099006)(10067099003)(22082099003)(261009223027099003)(18002099003)(261009221227099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: KRmDlafz2D8HSgI39IJRtl/9nnlEn/4DAGuZza5ht0ZWl40JRCDlJLaNdq1BQ8ydEq+UZ0+i/xg3pAu8ZN5xrochWBKdaEdn+Zt2RJPj8+pRdH3gWyX4BCLyHFVB+FwLeA761YWv5sW18FHArwbDROshlTvAd9uYgBkyqkpnILoKTeQksoIMRfFzC/dS1Jl9oQryBFS2bBXWXcHt9orOXycKfgh4fQCoN4SveCaKZ5nqUgeouU5eDlwhcyGbLTdWKe3G2/3oqrDimtMsk7nt347idPJ+FxMmtzPBBIMP2ZEKRxq0+1ryMLy4Vol6Y5FGqbgqeMrYBO672B4J+5VTJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7455
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF00008481.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: cf3b7975-e971-4105-4f27-08df560fc683
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|82310400026|36860700016|23010399003|376014|1800799024|35042699022|56012099006|11063799006|6133799003|3023799007|22082099003|18002099003|10067099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261009221227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: i2FCBuy58dBwMmUS8N5mhi45OafjSoto52GnVSi2uilDg10DoclbIvCw4CS86KnkTQ8bwYJXVrF4egs/B5/XmMr2iiPw0/tmWcFaydXiGEgEvUxjoRVqq1avXAaGVaoAQ88X7sS+dkTY4BP0WXn1ftGZ53FONLGAnrFwojal3uiayfkoElHs43LFMAymv/wTn+5W9ODmBtD9iJ81/6PEXBBucaxf8WGywlDWSXZ7Rwr9ONqTJI0uPt0Bi6V1uBE/9sZdfdjPuzNwIx/8P564RGfXS1cSwdQeTiBQVV47HovDyaXxhSIlPJLXqnzR1oFp4jjgvXH85fBqN5YP2t/hzgtr4t1NYBsz7/ZTeeKkJMjd+oUIAi18QdaGZbbB2huarwSU6sz+ntNYUi5CuhUlJPzikf3Pwt/MJ+o3ozZwmz/Qae9QNJ+q88Vw9dMpKizJ8772fq+PTQV8I4e/6tMN0Kh2jB0/UgMjBaZWkVwOH0hjlk67Mb7yI0jPASsbYUaik8GIXQxs/s9hVQb2JpV+X3qppvGAPdGBWM7YYIQLEV1Wo/9uu/e+AlkVx5P5j5UqzrEqcZVqlS7lPw/E7Uo7zLECpM1Sb0JVCeSMLqN2xgd3aMSGR/9nK97Ld5AKUjKulO4KXD8UwFUdC4pOX3o2Ffmnfbxcl2IvSV8HTy/6P5fZ10/hc2oQFbkEazGd4Kyt9r8f4kS+HEeisvH8F3A3gQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(35042699022)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Rh8EMdCUA0Qb1vjp8EGeqihpvlKLJ5YWrNpy9VGiopbvsoGSUoqPMP4nb1U61l+lMky6hhaIZKmWd0+HeOQoWNC2a5CKjJSPtWzOIHcIVs/qW7zckLcP0OgWwMqLNKqG/LjXOm9LAyUGoz/bmyG37KurCIllX5y4cyCyKjiUh9Lr2JketB5O0eGPqouxoiMnWOUzEnfx3S75Sw7UhB4cIWkkaEhWeFaszTKqm9Yrgjqkav+DCKHWTE8Ye2OyZ/wf2N57DtxQlVXaTAt5bklHYP16PbEi9EiJVd8g7gRWdOKiUdbHcNDrmKlhXyAlbprtgDtK6YYt7tplws/KtfV8TkYqERhRHzMtfhD5W+0b7DrFymCLLsKzyVdJ2O+bQ95ivkNHSktUIVrah1qTc8rFL3V4j8nPYo5/P0LDw7grG0QeCseNuUSOptI4kpBRokXT
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:03.4810 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c63e989-23eb-4ba5-ae29-08df560fdcaf
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008481.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR08MB630288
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

Add the VM-side access-window component for Mali v15 GPUs.

Negotiate the AM message version, request GPU access from the
arbiter, and wait for the window-open interrupt. Yield GPU access
during suspend.

Keep hardware binding in panthor_hw_init(). Call
panthor_hw_info_init() to read GPU information after
panthor_aw_init() obtains GPU access.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v3:
- Disable and synchronize mailbox retry work on suspend and failed
  resume. Requeue it on resume so pending messages can be sent.
v2:
- Introduce spinlock to protect and serialize state acquisition and
  updates.
- Make panthor_aw_request recheck states after wait to handle unexpected
  state transitions and prevent timing out waiting on an invalid state.
- Tighten protocol version checks and reject sending GPU_REQUEST to
  incompatible arbiter.
- Handle lost GPU_REQUEST message if arbiter was restarted
- Add WINDOW_CLOSED and WINDOW_OPENED handling.
- Fix indentation for IRQ_NONE return in the IRQ raw handler.
- clean up IRQ state during failed initialization and termination.
- Handle yielding of the GPU during termination.
- Split GPU_STOPPED state into YIELDING and SUSPEND_PENDING. Removed old
  GPU_STOP state as we no longer support the ARB_VM_GPU_STOP message.
v1:
- Adapt AW IRQ handling to the updated IRQ locking/state interfaces and
  reuse panthor_irq_suspend().
- Handle -ENOSPC from AM message sending when the outgoing FIFO is full.

 drivers/gpu/drm/panthor/Makefile         |   1 +
 drivers/gpu/drm/panthor/panthor_aw.c     | 500 +++++++++++++++++++++++
 drivers/gpu/drm/panthor/panthor_aw.h     |  42 ++
 drivers/gpu/drm/panthor/panthor_device.c |  15 +-
 drivers/gpu/drm/panthor/panthor_device.h |   4 +
 drivers/gpu/drm/panthor/panthor_hw.c     |   8 +-
 drivers/gpu/drm/panthor/panthor_hw.h     |   2 +
 7 files changed, 565 insertions(+), 7 deletions(-)
 create mode 100644 drivers/gpu/drm/panthor/panthor_aw.c
 create mode 100644 drivers/gpu/drm/panthor/panthor_aw.h

diff --git a/drivers/gpu/drm/panthor/Makefile b/drivers/gpu/drm/panthor/Makefile
index 5d4d0ae64952e..aa48212653dc3 100644
--- a/drivers/gpu/drm/panthor/Makefile
+++ b/drivers/gpu/drm/panthor/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0 or MIT
 
 panthor-y := \
+	panthor_aw.o \
 	panthor_devfreq.o \
 	panthor_device.o \
 	panthor_drv.o \
diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panthor/panthor_aw.c
new file mode 100644
index 0000000000000..67d2bf8f8c7a0
--- /dev/null
+++ b/drivers/gpu/drm/panthor/panthor_aw.c
@@ -0,0 +1,500 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+
+#include <drm/drm_managed.h>
+#include <drm/drm_print.h>
+#include <drm/drm_drv.h>
+
+#include "panthor_am_msg.h"
+#include "panthor_aw.h"
+#include "panthor_device.h"
+#include "panthor_fw.h"
+#include "panthor_hw.h"
+#include "panthor_sched.h"
+
+#include "panthor_trace.h"
+
+#define WINDOW_CONTROL_BASE				0x0
+#define WINDOW_CONTROL_SIZE				0x1000
+
+#define WINDOW_STATUS					0x43c
+#define   WINDOW_STATUS_IRQ_WINDOW_CONTROL		BIT(0)
+#define   WINDOW_STATUS_IRQ_GPU_CONTROL			BIT(1)
+#define   WINDOW_STATUS_IRQ_GPU_POWER			BIT(2)
+#define   WINDOW_STATUS_IRQ_JOB_CONTROL			BIT(3)
+#define   WINDOW_STATUS_IRQ_MMU_CONTROL			BIT(4)
+#define   WINDOW_STATUS_WINDOW_OPEN			BIT(31)
+
+#define WINDOW_INT_BASE					0x440
+#define   WINDOW_IRQ_MESSAGE				BIT(0)
+#define   WINDOW_IRQ_INVALID_ACCESS			BIT(1)
+#define   WINDOW_IRQ_WINDOW_OPENING			BIT(2)
+#define   WINDOW_IRQ_WINDOW_OPENED			BIT(3)
+#define   WINDOW_IRQ_WINDOW_CLOSED			BIT(4)
+
+#define WINDOW_MESSAGE_BASE				0x460
+
+#define WINDOW_IRQ_MASK \
+	(WINDOW_IRQ_MESSAGE | WINDOW_IRQ_WINDOW_OPENED | WINDOW_IRQ_WINDOW_CLOSED)
+
+#define PANTHOR_AW_HANDSHAKE_TIMEOUT_MS			(5 * MSEC_PER_SEC)
+#define PANTHOR_AW_GPU_REQUEST_TIMEOUT_MS		(5 * MSEC_PER_SEC)
+#define PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS		(5 * MSEC_PER_SEC)
+
+#define panthor_aw_wait_cond(_aw, _cond, _timeout_ms)				\
+({										\
+	int __ret = 0;								\
+	if (!wait_event_timeout((_aw)->waitqueue, _cond,			\
+				msecs_to_jiffies(_timeout_ms)))			\
+		if (!(_cond))							\
+			__ret = -ETIMEDOUT;					\
+	__ret;									\
+})
+
+struct panthor_aw {
+	/** @ptdev: Pointer to Panthor device */
+	struct panthor_device *ptdev;
+
+	/** @iomem: CPU mapping of WINDOW_CONTROL iomem region */
+	void __iomem *iomem;
+
+	/** @irq: IRQ data */
+	struct panthor_irq irq;
+
+	/** @msg: Messaging data */
+	struct panthor_am_msg msg;
+
+	/** @waitqueue: Event wait queue. Not IRQ safe */
+	wait_queue_head_t waitqueue;
+
+	/** @lock: Protects @state */
+	spinlock_t lock;
+
+	/** @state: Current state of the AW */
+	atomic_t state;
+
+	/** @wq: Scheduler workqueue to dispatch events */
+	struct workqueue_struct *wq;
+
+	/** @msg_retry_work: Work to resend messages */
+	struct work_struct msg_retry_work;
+};
+
+static bool panthor_aw_is_open(struct panthor_aw *aw)
+{
+	return gpu_read(aw->iomem, WINDOW_STATUS) & WINDOW_STATUS_WINDOW_OPEN;
+}
+
+static void panthor_aw_state_set(struct panthor_aw *aw, enum panthor_aw_state new)
+{
+	atomic_set(&aw->state, new);
+
+	wake_up_all(&aw->waitqueue);
+}
+
+static bool panthor_aw_state_try_set(struct panthor_aw *aw,
+				     enum panthor_aw_state expected,
+				     enum panthor_aw_state new)
+{
+	int old_state = atomic_cmpxchg(&aw->state, expected, new);
+	bool res = (old_state == expected);
+
+	if (res)
+		wake_up_all(&aw->waitqueue);
+
+	return res;
+}
+
+static int panthor_aw_state_wait(struct panthor_aw *aw,
+				 enum panthor_aw_state target, u32 timeout_ms)
+{
+	return panthor_aw_wait_cond(aw, atomic_read(&aw->state) == target, timeout_ms);
+}
+
+static void panthor_aw_msg_retry_work(struct work_struct *work)
+{
+	struct panthor_aw *aw =
+		container_of(work, struct panthor_aw, msg_retry_work);
+	struct panthor_am_msg *msg = &aw->msg;
+	int ret;
+
+	ret = panthor_am_msg_retry(msg);
+	if (ret == -EINVAL)
+		drm_warn(&aw->ptdev->base, "Send FIFO unexpectedly empty");
+
+	if (ret == -EBUSY || ret == -EAGAIN)
+		queue_work(aw->wq, &aw->msg_retry_work);
+}
+
+static void panthor_aw_send_msg(struct panthor_aw *aw, u64 message)
+{
+	struct panthor_device *ptdev = aw->ptdev;
+	int ret;
+
+	ret = panthor_am_msg_send(&aw->msg, message);
+	if (ret == -ENOSPC)
+		drm_err(&ptdev->base, "Send FIFO is full");
+
+	if (ret == -EBUSY) {
+		drm_dbg(&ptdev->base, "Pending messages, scheduling retry work");
+		queue_work(aw->wq, &aw->msg_retry_work);
+	}
+}
+
+static void panthor_aw_handshake_handle(struct panthor_aw *aw, u64 message)
+{
+	struct panthor_device *ptdev = aw->ptdev;
+	bool acked = AM_MSG_ACK_GET(message);
+	u8 version = AM_MSG_VERSION_GET(message);
+	u8 reply_version = AM_MSG_CURRENT_VERSION;
+	int ret;
+
+	ret = panthor_am_msg_version_validate(&aw->msg, version, acked,
+					      &reply_version);
+	if (ret == -EOPNOTSUPP)
+		drm_warn(&ptdev->base,
+			 "Msg protocol version less than minimum supported (%u < %u)",
+			 version, AM_MSG_MIN_SUPPORTED_VERSION);
+
+	if (!acked) {
+		u64 reply = VM_ARB_INIT_MAKE(1, reply_version);
+
+		panthor_aw_send_msg(aw, reply);
+
+		guard(spinlock_irqsave)(&aw->lock);
+
+		/*
+		 * If state is GPU_REQUEST, arbiter previously completed
+		 * handshake, New INIT could mean that the arbiter was restarted
+		 * and we need to resend GPU_REQUEST.
+		 */
+		if (atomic_read(&aw->state) == PANTHOR_AW_STATE_GPU_REQUEST) {
+			panthor_aw_send_msg(aw, VM_ARB_GPU_REQUEST);
+			return;
+		}
+	}
+
+	scoped_guard(spinlock_irqsave, &aw->lock)
+		panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_INIT,
+					 PANTHOR_AW_STATE_READY);
+}
+
+static void panthor_aw_handshake_init(struct panthor_aw *aw)
+{
+	u64 message = VM_ARB_INIT_MAKE(0, AM_MSG_CURRENT_VERSION);
+
+	panthor_aw_send_msg(aw, message);
+}
+
+static void panthor_aw_handle_message(struct panthor_aw *aw)
+{
+	struct panthor_device *ptdev = aw->ptdev;
+	const u64 message = panthor_am_msg_read(&aw->msg);
+	const u8 msg_id = AM_MSG_ID_GET(message);
+
+	/* currently only support ARB_VM_INIT */
+	if (msg_id == ARB_VM_INIT)
+		panthor_aw_handshake_handle(aw, message);
+	else
+		drm_warn(&ptdev->base, "Unsupported msg id (0x%x)", msg_id);
+}
+
+static void panthor_aw_handle_window_closed(struct panthor_aw *aw)
+{
+	struct panthor_device *ptdev = aw->ptdev;
+
+	guard(spinlock_irqsave)(&aw->lock);
+
+	if (panthor_aw_is_open(aw))
+		return;
+
+	switch (atomic_read(&aw->state)) {
+	case PANTHOR_AW_STATE_GPU_GRANTED:
+		/* TODO: schedule cleanup */
+		break;
+	case PANTHOR_AW_STATE_GPU_REQUEST:
+		/*
+		 * Window may have been closed immediately after opening.
+		 * Setting state back to READY will prevent WINDOW_OPENED from
+		 * mistakenly transitioning the state to GRANTED.
+		 */
+	case PANTHOR_AW_STATE_YIELDING:
+		/* Triggered from messaged-based yield. Unblock its wait */
+		panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
+		break;
+	default:
+		drm_warn(&ptdev->base, "Unexpected WINDOW_CLOSED received");
+		break;
+	}
+}
+
+static void panthor_aw_handle_window_opened(struct panthor_aw *aw)
+{
+	guard(spinlock_irqsave)(&aw->lock);
+
+	if (!panthor_aw_is_open(aw))
+		return;
+
+	switch (atomic_read(&aw->state)) {
+	case PANTHOR_AW_STATE_GPU_GRANTED:
+	case PANTHOR_AW_STATE_SUSPEND_PENDING:
+	case PANTHOR_AW_STATE_INIT:
+		break;
+	case PANTHOR_AW_STATE_GPU_REQUEST:
+		panthor_aw_state_set(aw, PANTHOR_AW_STATE_GPU_GRANTED);
+		break;
+	default:
+		panthor_aw_state_set(aw, PANTHOR_AW_STATE_YIELDING);
+		panthor_aw_send_msg(aw, VM_ARB_GPU_STOPPED);
+	}
+}
+
+static irqreturn_t panthor_aw_irq_raw_hander(int irq, void *data)
+{
+	struct panthor_irq *pirq = data;
+	struct panthor_device *ptdev = pirq->ptdev;
+	struct panthor_aw *aw = ptdev->aw;
+	u32 status;
+
+	scoped_guard(spinlock_irqsave, &pirq->lock) {
+		if (pirq->state != PANTHOR_IRQ_STATE_ACTIVE)
+			return IRQ_NONE;
+	}
+
+	status = gpu_read(pirq->iomem, INT_STAT);
+	if (!status)
+		return IRQ_NONE;
+
+	if (status & WINDOW_IRQ_MESSAGE)
+		panthor_aw_handle_message(aw);
+
+	if (status & WINDOW_IRQ_WINDOW_CLOSED)
+		panthor_aw_handle_window_closed(aw);
+
+	if (status & WINDOW_IRQ_WINDOW_OPENED)
+		panthor_aw_handle_window_opened(aw);
+
+	gpu_write(pirq->iomem, INT_CLEAR, status);
+
+	return IRQ_HANDLED;
+}
+
+static void panthor_aw_irq_suspend(struct panthor_irq *pirq)
+{
+	panthor_irq_suspend(pirq);
+}
+
+static void panthor_aw_irq_resume(struct panthor_irq *pirq)
+{
+	guard(spinlock_irqsave)(&pirq->lock);
+
+	pirq->state = PANTHOR_IRQ_STATE_ACTIVE;
+	gpu_write(pirq->iomem, INT_MASK, pirq->mask);
+}
+
+static int panthor_request_aw_irq(struct panthor_device *ptdev,
+				  struct panthor_irq *pirq, int irq,
+				  void __iomem *iomem)
+{
+	pirq->ptdev = ptdev;
+	pirq->irq = irq;
+	pirq->mask = 0;
+	pirq->iomem = iomem;
+	spin_lock_init(&pirq->lock);
+	pirq->state = PANTHOR_IRQ_STATE_SUSPENDED;
+
+	gpu_write(pirq->iomem, INT_MASK, 0);
+	return devm_request_irq(ptdev->base.dev, irq, panthor_aw_irq_raw_hander,
+				IRQF_SHARED, "panthor-aw", pirq);
+}
+
+static int panthor_aw_request(struct panthor_aw *aw)
+{
+	enum panthor_aw_state state;
+	u32 timeout_ms;
+	int ret;
+
+again:
+	scoped_guard(spinlock_irqsave, &aw->lock) {
+		state = atomic_read(&aw->state);
+
+		switch (state) {
+		case PANTHOR_AW_STATE_GPU_GRANTED:
+			return 0;
+		case PANTHOR_AW_STATE_SUSPEND_PENDING:
+			return -EAGAIN;
+		case PANTHOR_AW_STATE_INIT:
+			panthor_aw_handshake_init(aw);
+			timeout_ms = PANTHOR_AW_HANDSHAKE_TIMEOUT_MS;
+			break;
+		case PANTHOR_AW_STATE_READY:
+			if (!panthor_am_msg_supported(&aw->msg)) {
+				drm_err(&aw->ptdev->base,
+					"unsupported protocol version 0x%x. MIN: 0x%x CUR: 0x%x",
+					aw->msg.version,
+					AM_MSG_MIN_SUPPORTED_VERSION,
+					AM_MSG_CURRENT_VERSION);
+				return -EOPNOTSUPP;
+			}
+
+			panthor_aw_state_set(aw, PANTHOR_AW_STATE_GPU_REQUEST);
+			panthor_aw_send_msg(aw, VM_ARB_GPU_REQUEST);
+			fallthrough;
+		case PANTHOR_AW_STATE_GPU_REQUEST:
+			timeout_ms = PANTHOR_AW_GPU_REQUEST_TIMEOUT_MS;
+			break;
+		case PANTHOR_AW_STATE_YIELDING:
+			timeout_ms = PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS;
+			break;
+		}
+
+		state = atomic_read(&aw->state);
+	}
+
+	ret = panthor_aw_wait_cond(aw, atomic_read(&aw->state) != state, timeout_ms);
+	if (ret) {
+		scoped_guard(spinlock_irqsave, &aw->lock) {
+			switch (atomic_read(&aw->state)) {
+			case PANTHOR_AW_STATE_GPU_GRANTED:
+				return 0;
+			case PANTHOR_AW_STATE_GPU_REQUEST:
+				panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
+				break;
+			default:
+				break;
+			}
+		}
+
+		return ret;
+	}
+
+	goto again;
+}
+
+static int __panthor_aw_suspend(struct panthor_aw *aw)
+{
+	scoped_guard(spinlock_irqsave, &aw->lock) {
+		switch (atomic_read(&aw->state)) {
+		case PANTHOR_AW_STATE_READY:
+			return 0;
+		case PANTHOR_AW_STATE_SUSPEND_PENDING:
+			return 0;
+		case PANTHOR_AW_STATE_GPU_GRANTED:
+			panthor_aw_state_set(aw, PANTHOR_AW_STATE_YIELDING);
+			panthor_aw_send_msg(aw, VM_ARB_GPU_STOPPED);
+			break;
+		default:
+			break;
+		}
+	}
+
+	return panthor_aw_state_wait(aw, PANTHOR_AW_STATE_READY,
+				     PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS);
+}
+
+int panthor_aw_init(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw;
+	int irq;
+	int ret;
+
+	if (!panthor_hw_has_gpu_discover(ptdev))
+		return 0;
+
+	aw = drmm_kzalloc(&ptdev->base, sizeof(*aw), GFP_KERNEL);
+	if (!aw)
+		return -ENOMEM;
+
+	aw->wq = drmm_alloc_ordered_workqueue(&ptdev->base, "panthor-aw-wq", 0);
+	if (IS_ERR(aw->wq))
+		return PTR_ERR(aw->wq);
+
+	aw->ptdev = ptdev;
+	aw->iomem = ptdev->iomem;
+
+	INIT_WORK(&aw->msg_retry_work, panthor_aw_msg_retry_work);
+
+	init_waitqueue_head(&aw->waitqueue);
+	spin_lock_init(&aw->lock);
+	atomic_set(&aw->state, PANTHOR_AW_STATE_INIT);
+
+	panthor_am_msg_init(&aw->msg, aw->iomem + WINDOW_MESSAGE_BASE);
+
+	ptdev->aw = aw;
+
+	irq = platform_get_irq_byname(to_platform_device(ptdev->base.dev), "gpu");
+	if (irq < 0)
+		return irq;
+
+	ret = panthor_request_aw_irq(ptdev, &aw->irq, irq, aw->iomem + WINDOW_INT_BASE);
+	if (ret)
+		return ret;
+
+	panthor_irq_enable_events(&aw->irq, WINDOW_IRQ_MASK);
+	panthor_aw_irq_resume(&aw->irq);
+
+	ret = panthor_aw_request(aw);
+	if (ret)
+		panthor_aw_unplug(ptdev);
+
+	return ret;
+}
+
+void panthor_aw_unplug(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+
+	if (!aw)
+		return;
+
+	if (!IS_ENABLED(CONFIG_PM) || pm_runtime_active(ptdev->base.dev)) {
+		__panthor_aw_suspend(aw);
+		panthor_aw_irq_suspend(&aw->irq);
+	}
+
+	disable_work_sync(&aw->msg_retry_work);
+}
+
+int panthor_aw_resume(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+	int ret;
+
+	if (!aw)
+		return 0;
+
+	panthor_aw_irq_resume(&aw->irq);
+	enable_and_queue_work(aw->wq, &aw->msg_retry_work);
+
+	ret = panthor_aw_request(aw);
+	if (ret) {
+		drm_warn(&ptdev->base, "Timedout waiting for GPU to be granted");
+		goto err_out;
+	}
+
+	return 0;
+
+err_out:
+	panthor_aw_irq_suspend(&aw->irq);
+	disable_work_sync(&aw->msg_retry_work);
+	return ret;
+}
+
+int panthor_aw_suspend(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+	int ret = 0;
+
+	/* suspend hw components directly if AW is not supported */
+	if (!aw)
+		return 0;
+
+	ret = __panthor_aw_suspend(aw);
+
+	panthor_aw_irq_suspend(&aw->irq);
+	disable_work_sync(&aw->msg_retry_work);
+	return ret;
+}
diff --git a/drivers/gpu/drm/panthor/panthor_aw.h b/drivers/gpu/drm/panthor/panthor_aw.h
new file mode 100644
index 0000000000000..60d5c8b6c9afc
--- /dev/null
+++ b/drivers/gpu/drm/panthor/panthor_aw.h
@@ -0,0 +1,42 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_AW_H__
+#define __PANTHOR_AW_H__
+
+#include <linux/types.h>
+
+struct panthor_device;
+
+/**
+ * enum panthor_aw_state - Enumeration of possible Access Window states
+ */
+enum panthor_aw_state {
+	/** @PANTHOR_AW_STATE_INIT: Initial state, prior to handshake. */
+	PANTHOR_AW_STATE_INIT = 0,
+
+	/** @PANTHOR_AW_STATE_READY: Handshake with Resource Group completed. */
+	PANTHOR_AW_STATE_READY,
+
+	/** @PANTHOR_AW_STATE_GPU_REQUEST: AW requested for GPU access. */
+	PANTHOR_AW_STATE_GPU_REQUEST,
+
+	/** @PANTHOR_AW_STATE_GPU_GRANTED: AW is granted GPU access. */
+	PANTHOR_AW_STATE_GPU_GRANTED,
+
+	/** @PANTHOR_AW_STATE_YIELDING: Stopped GPU access, pending close. */
+	PANTHOR_AW_STATE_YIELDING,
+
+	/** @PANTHOR_AW_STATE_SUSPEND_PENDING: AW closed, pending host cleanup. */
+	PANTHOR_AW_STATE_SUSPEND_PENDING,
+};
+
+int panthor_aw_init(struct panthor_device *ptdev);
+
+void panthor_aw_unplug(struct panthor_device *ptdev);
+
+int panthor_aw_resume(struct panthor_device *ptdev);
+
+int panthor_aw_suspend(struct panthor_device *ptdev);
+
+#endif
diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 9687c59de3505..98c0dd3ce7bcb 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -16,6 +16,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
+#include "panthor_aw.h"
 #include "panthor_devfreq.h"
 #include "panthor_device.h"
 #include "panthor_fw.h"
@@ -100,6 +101,7 @@ void panthor_device_unplug(struct panthor_device *ptdev)
 	panthor_gem_shrinker_unplug(ptdev);
 	panthor_gpu_unplug(ptdev);
 	panthor_pwr_unplug(ptdev);
+	panthor_aw_unplug(ptdev);
 
 	pm_runtime_dont_use_autosuspend(ptdev->base.dev);
 	pm_runtime_put_sync_suspend(ptdev->base.dev);
@@ -259,10 +261,18 @@ int panthor_device_init(struct panthor_device *ptdev)
 	if (ret)
 		goto err_rpm_put;
 
-	ret = panthor_pwr_init(ptdev);
+	ret = panthor_aw_init(ptdev);
 	if (ret)
 		goto err_rpm_put;
 
+	ret = panthor_hw_info_init(ptdev);
+	if (ret)
+		goto err_unplug_aw;
+
+	ret = panthor_pwr_init(ptdev);
+	if (ret)
+		goto err_unplug_aw;
+
 	ret = panthor_gpu_init(ptdev);
 	if (ret)
 		goto err_unplug_pwr;
@@ -322,6 +332,9 @@ int panthor_device_init(struct panthor_device *ptdev)
 err_unplug_pwr:
 	panthor_pwr_unplug(ptdev);
 
+err_unplug_aw:
+	panthor_aw_unplug(ptdev);
+
 err_rpm_put:
 	pm_runtime_put_sync_suspend(ptdev->base.dev);
 	return ret;
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 31f9341b5aeda..87c83e9d2bf48 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -21,6 +21,7 @@
 
 #include "panthor_device_io.h"
 
+struct panthor_aw;
 struct panthor_csf;
 struct panthor_csf_ctx;
 struct panthor_device;
@@ -205,6 +206,9 @@ struct panthor_device {
 	/** @hw: GPU-specific data. */
 	struct panthor_hw *hw;
 
+	/** @aw: AW-specific data */
+	struct panthor_aw *aw;
+
 	/** @pwr: Power control management data. */
 	struct panthor_pwr *pwr;
 
diff --git a/drivers/gpu/drm/panthor/panthor_hw.c b/drivers/gpu/drm/panthor/panthor_hw.c
index eb47bb4f478e4..620ceab0cb3a0 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.c
+++ b/drivers/gpu/drm/panthor/panthor_hw.c
@@ -352,7 +352,7 @@ static int panthor_gpu_info_init(struct panthor_device *ptdev)
 	return overload_shader_present(ptdev);
 }
 
-static int panthor_hw_info_init(struct panthor_device *ptdev)
+int panthor_hw_info_init(struct panthor_device *ptdev)
 {
 	u64 l2_features;
 	u32 prod_id, major, minor, status;
@@ -471,9 +471,5 @@ int panthor_hw_init(struct panthor_device *ptdev)
 	if (ret)
 		return ret;
 
-	ret = panthor_hw_bind_device(ptdev);
-	if (ret)
-		return ret;
-
-	return panthor_hw_info_init(ptdev);
+	return panthor_hw_bind_device(ptdev);
 }
diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
index 8d61a1099aa5e..8a966cacb0e17 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.h
+++ b/drivers/gpu/drm/panthor/panthor_hw.h
@@ -66,6 +66,8 @@ struct panthor_hw {
 };
 
 int panthor_hw_init(struct panthor_device *ptdev);
+int panthor_hw_info_init(struct panthor_device *ptdev);
+
 int panthor_hw_power_status_register(void);
 void panthor_hw_power_status_unregister(void);
 
-- 
2.43.0

