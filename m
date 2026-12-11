Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B87606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hCx9eCf5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hCx9eCf5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 539BE113512;
	Fri, 11 Dec 2026 16:08:33 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013043.outbound.protection.outlook.com [52.101.72.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5653F11350B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:14 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=wjp1QU/XHB2jLgvzbP+2N+5D/vy6bA9HqsufIFUDC0IuZaXVqAwpoEhdg3uuBSKlTku4730ZhqlWHsOSqqsO3LjIjG2u3cEdhb+evAAQa7a8a++y4qTnZBzEzAJVtvoofIEHyJFZgyVRkMmc9343/edaZexB5w3ND77F/P4J+jzfhxcTXzdZVpaEXuIFEEFVmyAhQnPQXisGmwtbUh/McgsG/A2XH/4krqnLLwvpqXRBtlpJryfP2v8sAFOc0pdXukoGHT6K51GQiTr+3NAUWGu21rXdEMaTwQE8mTrz17xZ6FSbBabnvYyulWLkM3G1A0lYZ8p1OQqMASRbeUYSkg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LncG1ceqN7V/XYnj+sT+naJ0ziFOZuqYurQAFiQoGcM=;
 b=Og4NqbQnCxKK2wcrAekO5mfJOujyWFSkxAJfHDAFFfR5GB9kW5Xi1W2s9W4VOPKyHLWWcf9IlvCHQZEikM6eHjWCeVsTGgzIBFqho4jz6xSc9fKucIS54CCtV2IfrWTwUygQKxvWSUXhilcYFICJBzyWoaQr8h8w92r4tnvfBZvHK7xQhWHL39IdNvJzk/GjW+kkLl3H5KLkLFz4vrozowDGp3+DjSgu5XjVUtZWJjgtX6iWkSJRi2Br7VcP+v0xvry5CC/RWVd18SBZoeiNY5ndgvYNt8xRfgPciyv0dqGki6BB0vmxQqy8B2B7Ayx8KjYoofqsu88i2XcR82sZPA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LncG1ceqN7V/XYnj+sT+naJ0ziFOZuqYurQAFiQoGcM=;
 b=hCx9eCf5OLF+ykFsFWiLTDmDYJyn9PEU30q62Yg2ULPSwVh7v2V7+YcgjsP1nl/REcc9X+uow3mHQ4Cv43OmzgQKE01XyD9mdZ9UOBP/RczrSQoThiuHIwui/eaQlBS5mVfeSMuMObmWkyHoSTyPp7JhaStCvvX8IbvRhQVgue4=
Received: from AM6PR05CA0058.eurprd05.prod.outlook.com (2603:10a6:20b:2e::19)
 by MRWPR08MB11236.eurprd08.prod.outlook.com (2603:10a6:501:74::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:08:08 +0000
Received: from CPH1EPF00000525.eurprd05.prod.outlook.com
 (2603:10a6:20b:2e:cafe::9d) by AM6PR05CA0058.outlook.office365.com
 (2603:10a6:20b:2e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000525.mail.protection.outlook.com (10.167.241.136) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OOv0aQqIywpw+iX1ROVW0QkPYX/h7/6L+XlB6ksVoZF1gp2deQmvaCz4UbBjLKl6CYaiOQ0ymffiA158T3ByqrSqzIs7YeKoYV1ErdnKbEIItlp+FIJ37d9S8/I1hQrzR3G6GWlGGkt4HKCG5daLIFGi8ot6wDtO1TtPj/qk2mlJ5KHZHtBGqVAck3cTesOBEwAuay3K0n766ZyyHVi8MDIq6u8t8MafAKOtaSs45BvGSkfNTMR/HFp2ycATk/yfPc6j71+gqMrITeBJX864Yeu9RCuh9IwF8gxJdpgeDwqhsO6hCAbalapwNjHQlNoj+eQRZTmp/F7vKN465cNmtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LncG1ceqN7V/XYnj+sT+naJ0ziFOZuqYurQAFiQoGcM=;
 b=FWz27mNjDLY0u+GPxvq+hb15QaUxdf682sJeVJ8Bs5sQ0hQcTuJ66u3cJFQvS8ceIAx+5G61ocqISByX4nc+Eyms5q4ZeQuoZCtrFgmIjbxodkUIf//o19Q2YA15hFts2hzL1bbCuujRn1mRrdw3hKmoVbqvqd02jDOwNAcd4v8nkU9IG1Aneq+tPR+IpKosoC/+CqofJZ47MzXkKSODeDdtcBnmWkZzfymWFgz9Atwm3B2JwnLrNqFKH4Ys0sNgTNyDPv0xPE8TLVQJLNGK0jUFJ7m52Wm/BFXUDB5sQ9DkemH4xdS5u9oqxHOf7Bnpa/OCgPl/oAWbXzOsvpro7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LncG1ceqN7V/XYnj+sT+naJ0ziFOZuqYurQAFiQoGcM=;
 b=hCx9eCf5OLF+ykFsFWiLTDmDYJyn9PEU30q62Yg2ULPSwVh7v2V7+YcgjsP1nl/REcc9X+uow3mHQ4Cv43OmzgQKE01XyD9mdZ9UOBP/RczrSQoThiuHIwui/eaQlBS5mVfeSMuMObmWkyHoSTyPp7JhaStCvvX8IbvRhQVgue4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by MIWPR08MB279469.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:34 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:34 +0000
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
Subject: [PATCH v1 09/13] drm/panthor: Add default slice assignment support
 for v15-AE GPUs
Date: Fri, 11 Dec 2026 16:06:31 +0000
Message-ID: <20261211160642.652431-10-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LN2PEPF0002029C.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5d3) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|MIWPR08MB279469:EE_|CPH1EPF00000525:EE_|MRWPR08MB11236:EE_
client-request-id: 70f07a68-ddc1-4c75-aece-127ff81ad602
request-id: dffb9f3f-7143-4292-427d-08df57a0de29
X-MS-Office365-Filtering-Correlation-Id: 857e8471-110c-4583-355d-08df57a0f231
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info-Original: /FGBgTaKFrBaTCopdJeyhmBdwJdFyTBqCxyM33iXO7+uEEL161hTMgYI6RHJAPft6fM26wzVp2boTKrzmvsdxgNlVJAnyK8tJhb0gHuFWrQ9ByjCvRRcHp89zBOrZ2UmgXJufQ5ojuLcyuHCxKCMPLXkfrxzG84Re7aD8pOMYxzt3i27SSi6slZDh64mKAZLYYNdjvuaT7xwVnIIXjZ8scrQCWfXWH/EBYk0oqbQRFEybttlbFvUOSZ364i7YhO4tYm2L5bYeLUIToTmdcjQB8wXyKxQheYVM22kzbpWHX0k1w0Y8a6k6REHkGLCxno48OPSUQ3GyWUGz8zARTVjVOoOAWOr6MlVhKUoz/ub1HFydLl3y9tN9KVURNHijy0Ggk4WrWRNztCQh7IjAtQ8Z0QC6cv+T5rH2dGTvq3KlXEIZaJ4bMm9kY0In+dCpZQH9RjlvKgYuCnN+KhGJXkwSIr8qJk5GPg91CiVbil3Xz1VA5nyyZ2nathMjs48TNub8RTrEPL/6uyNxE77xs/n5xA/R3IzcBoe0+aT+4r8lDvL3iTs1LztraRp0h+WnX4s5GR9EMOPGqICz43AyVSxAi7FrtoQ7Q+B3nqpL8v4hmuSYzj9eaxETeA2py4a1ZQVTUYnlaC5G9/+Ncp6FiA6Wy4/yOmgLTEKrBVvYgZSwcA=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: n017DRBD2DMOnWN8T1unmefb1GNFKK5AcYt9ODq9sDxchFedOjqUdBtRbrKVhzzLACWTSsIzhKJm3/k0aQ2VVMtAFf9BRQ/ZE1uFNbPkvomiy9Yl8CzU8l9pT4MXbhZwds4uQvMoiE2ZSWgnh8uHm3v47NdO2EDH4Otr7ka7ViG7bkGLYAu10MsWgF8r4Iu8ilY0/icVBc08a40h2beFmNgIm7VMQqZWUyCoMPi7s/AESnGMrpvjFvAGKJai46zd8oyBgqJiaoo0+evx90VlyfrIOedMfVeF0YrCJeVS7o6BRt+6MCWnbMlsmFVGcnPvGr7dfymsCvkkZzjy4CzVnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR08MB279469
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000525.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: dffb9f3f-7143-4292-427d-08df57a0de29
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|82310400026|376014|1800799024|36860700016|35042699022|5023799004|11063799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261009223027099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 7mHNsD6oM2fxSsXLlvzOO7p8yMTlgQfoRuu4CmtGjRJZsXNJsTWLLU6ZiDy99/gyDnEwiQVhzoajlOVTS7KaS+SFuGeQ8DRawV8r8qLlXeWP5v8fhLrhWROU5DoR+m6/Px9yhPhNYV/s4YW1NNWRWLJ7ihypWjwLoznIBeM1UN1c8ByAIpFSeJ0iyPRpyaJXoKpLQjaHK6FoAvMjZPOudVqVsNp82Bmw8BskZpZSf2i1O1waXXT3LJJq2YIrImF3ejXbtArZvyJQ3zldCaZTrdrKeZo2dUtS3H818wYmN/yF4lLzJFAS4xuwLcUsM2D7fERYS3HLKEomwFWLVV5Z17jyQNqRn1OeuKKWR3LUDNDoAYq42bjTqmjKIWl/oFHKQVMp6icC2bE0wKtA/G6HlRpUycF37LFjav1Gfm2Bk4q8tF6ityyN6vNoPAYF8HUKkdPqRd//fPxxBEtF6xnk0NCE11fP2CztMu7U+AwZYdJfA42OoTTbxqzymb4nhYltV6KABWx/NTMRT4TBpwH9oe0QX1phwsaitvdtj9vnVsTdzFtEgx/kiiKkng6CeyUQaxjHM72JI3DDuh7rtC7h+clS8k2lfi/YH4h2A0njhSzkWmiFODLpQyl2FUX0+PTXdmxrBpX6LDLAtP/oQyAmFKQgX6YLFldqdG0DIV+wHM9tJ2UbJ0Bj8FuDSL2y7+AdLaHZhStAr87dmt+AII9KcA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(82310400026)(376014)(1800799024)(36860700016)(35042699022)(5023799004)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261009223027099003)(261026140227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: P5+Nb6CbJxtwdIIsF2qZ6NJJgvuFp9Bg2pM04fdQ/d+r1ar2ViY1FWtUoMcd2lfRFbgdpObVLSr1K2aKdSYbSTVvNSNh0OB2Ur2IckS9+9U35YuTbw1zfbmkWyuCx41W5niGXqG1Dk2gX1agJ0nN8u7MK1eIRTQsAeKqDRX/BWsK5AQLy4g36SeFxwdyO2UBHHWXTk1EKdEoSKBaP143uJhLRcHJgV7d3JCLfnizRJkoYxjB+6/cMYSc7EfVCTl8tmsmcJlCmA+7bVYSEB1HYaUslDH3fp0CLLue+0aw4bknJ6ja+/cqIgLOkfYamby8njkip2tWIzifw+4c+HTVQNVfJsf6nqAfMmYMiESCAsccms3ggK+kWJeY+iu1C2k8oyPuw0JXfGNk9tI3aeiUDiEOHu3fwoYThNej+2wjd+s5CsxxdpyIY+oSbRzwYHyS
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:07.7888 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 857e8471-110c-4583-355d-08df57a0f231
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000525.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR08MB11236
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

Parse default slice assignment masks and create partitions before
applying default access-window assignments.

Increase the arbitration limits to cover partition-capable GPUs,
validate slice masks against the owning resource group, and keep
schedulers disabled until both slices and access windows are assigned.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../panthor/arbitration/panthor_arbitration.h |   8 +-
 .../arbitration/panthor_arbitration_drv.c     | 101 +++++++++++++++++-
 2 files changed, 103 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index c0d1e3b01d16..f32ec6691cb3 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -15,14 +15,18 @@ struct panthor_arbitration_sched;
 struct panthor_partition_control;
 struct panthor_resource_group;
 
-#define AM_ARB_MAX_PC_COUNT			1
-#define AM_ARB_MAX_RG_COUNT			1
+#define AM_ARB_MAX_PC_COUNT			4
+#define AM_ARB_MAX_RG_COUNT			4
 #define AM_ARB_MAX_AW_COUNT			16
 #define AM_ARB_MAX_AW_MASK			GENMASK(AM_ARB_MAX_AW_COUNT - 1, 0)
+#define AM_ARB_MAX_SLICE_COUNT			8
 
 struct panthor_arbitration_dt_info {
 	/** @default_aw_masks: Default per-partition AW assignments */
 	u32 default_aw_masks[AM_ARB_MAX_PC_COUNT];
+
+	/** @default_slice_masks: Default per-partition slice assignments */
+	u32 default_slice_masks[AM_ARB_MAX_PC_COUNT];
 };
 
 /**
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 26d47de9ae0b..8c598825888b 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -22,6 +22,7 @@
 
 #define DT_ASSIGNMENTS				"arm,partition-assignments"
 #define DT_ASSIGNED_AW				"arm,access-window-mask"
+#define DT_ASSIGNED_SLICE			"arm,slice-mask"
 
 static int to_assigned_sched_idx(struct panthor_arbitration *adev, u8 aw_id)
 {
@@ -192,25 +193,61 @@ static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
 						 AM_ARB_MAX_AW_COUNT);
 }
 
+static int arbitration_dt_parse_assigned_slices(struct panthor_arbitration *adev)
+{
+	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+	int ret;
+
+	ret = arbitration_dt_parse_pc_u32_masks(adev, DT_ASSIGNED_SLICE,
+						 dt_info->default_slice_masks,
+						 AM_ARB_MAX_SLICE_COUNT);
+	if (ret)
+		return ret;
+
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		u32 slice_mask = dt_info->default_slice_masks[i];
+		u32 lowest_bit = slice_mask & -slice_mask;
+
+		if (slice_mask & (slice_mask + lowest_bit))
+			return dev_err_probe(
+				adev->dev, -EINVAL,
+				"%s[%d] mask (0x%x) must be contiguous",
+				DT_ASSIGNED_SLICE, i, slice_mask);
+	}
+
+	return 0;
+}
+
 static int arbitration_dt_parse_properties(struct panthor_arbitration *adev)
 {
+	int ret;
+
+	ret = arbitration_dt_parse_assigned_slices(adev);
+	if (ret)
+		return ret;
+
 	return arbitration_dt_parse_assigned_aw(adev);
 }
 
 static int arbitration_sched_try_start(struct panthor_arbitration *adev, u8 sched_id)
 {
 	struct panthor_arbitration_sched *sched;
+	struct panthor_partition_control *pc;
 	u32 aw_mask;
+	u8 slice_mask;
 
-	if (!adev->sched[sched_id])
-		return -EINVAL;
+	if (!adev->sched[sched_id] || !adev->pc[sched_id])
+		return 0;
 
 	sched = adev->sched[sched_id];
+	pc = adev->pc[sched_id];
 
-	scoped_guard(spinlock_irqsave, &adev->assignment_lock)
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+		slice_mask = panthor_partition_control_get_assigned_slices(pc);
 		aw_mask = arbitration_get_sched_aw_mask(adev, sched_id);
+	}
 
-	if (aw_mask)
+	if (aw_mask && slice_mask)
 		panthor_arbitration_sched_disable_clear(sched, ARB_SCHED_DISABLE_RESOURCE);
 	else
 		panthor_arbitration_sched_disable_set(sched, ARB_SCHED_DISABLE_RESOURCE);
@@ -285,6 +322,58 @@ static int arbitration_aw_assign_apply(struct panthor_arbitration *adev, u8 pc_i
 	return 0;
 }
 
+static int arbitration_slice_assign_apply(struct panthor_arbitration *adev, u8 pc_id)
+{
+	struct panthor_arbitration_dt_info *dt_info;
+	struct panthor_partition_control *pc;
+	struct panthor_resource_group *rg;
+	struct panthor_am_info *am_info;
+	struct device *dev = adev->dev;
+	u32 pc_slice_mask;
+	u32 rg_slice_mask;
+	int rg_idx;
+	int ret;
+
+	dt_info = &adev->dt_info;
+	rg_idx = adev->pc_rg_map[pc_id];
+	if (rg_idx < 0)
+		return 0;
+
+	rg = adev->rg[rg_idx];
+	pc = adev->pc[pc_id];
+
+	if (!pc || !adev->sched[pc_id] || !rg)
+		return 0;
+
+	am_info = panthor_resource_group_get_am_info(rg);
+
+	/* Skip if GPU does not support partitioning */
+	if (!panthor_am_has_partitioning(am_info))
+		return 0;
+
+	pc_slice_mask = dt_info->default_slice_masks[pc_id];
+	if (!pc_slice_mask)
+		return 0;
+
+	rg_slice_mask = panthor_resource_group_get_am_slice_mask(rg);
+
+	if (pc_slice_mask & ~rg_slice_mask)
+		return dev_err_probe(
+			dev, -EINVAL,
+			"%s[%d] (0x%x) must be a subset of slices assigned to the resource group 0x%x",
+			DT_ASSIGNED_SLICE, pc_id, pc_slice_mask, rg_slice_mask);
+
+	/*
+	 * Pre-emptively deallocate the partition in the unlikely event a
+	 * partition is already created.
+	 */
+	ret = panthor_partition_control_deallocate_partition(pc);
+	if (ret)
+		return ret;
+
+	return panthor_partition_control_create_partition(pc, pc_slice_mask);
+}
+
 static int arbitration_resource_init(struct panthor_arbitration *adev)
 {
 	u8 seen_pc_mask = 0;
@@ -315,6 +404,10 @@ static int arbitration_resource_init(struct panthor_arbitration *adev)
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
 		int ret;
 
+		ret = arbitration_slice_assign_apply(adev, i);
+		if (ret)
+			return ret;
+
 		ret = arbitration_aw_assign_apply(adev, i);
 		if (ret)
 			return ret;
-- 
2.43.0

