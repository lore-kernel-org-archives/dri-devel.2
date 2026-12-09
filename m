Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D056606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=crOLVa19;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=crOLVa19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8A2910EC18;
	Wed,  9 Dec 2026 16:17:29 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011001.outbound.protection.outlook.com [40.107.130.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E267910EC18
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:17 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=J3CPKk3nPxs3JnXuX4ykazQEt/ITALddQ2fPNc7hZKK6AmyiWJHqI4b1ICYJT4m8kXs2VRDe6a3u/O8sSF34sY55XUG4Cj+L8rLdxkeU75H8J0bTY5s/3cDpd5fZ+FM1VtbOMAplvX/s/2amQ5d3GAJkZa0+mko9faKiZHjPqR5RbrVCdZSFn2FUxsPuopFfDxweqyfeSvjvHxhkPw83YT0NIDxBgGJagXZFQstFa9jbQjrmxpt5Zg1tvtGsq5k/nTZyd8UWE2Ez8QI9+MyZUtixdMMG0vfeoFpz31sIKc7vRbzPzkKzpeCr3+xkGUzZ7oxt//Kk3TopnSEL/tfPIA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o5SnA0CE5WE0DYoQ0WZDJz750LMmyzvFuu2y+EmfYeg=;
 b=UcKAwqQifS46MJhkHLm51afjfI1V/mkgzxGUZVj+Fq1eAipJ3ZkYjrWagO5vyeJoMtPJUd8IuFRoZg/P24COXND3czwDdKNo5uCwm5Z6p7T3Lffo0ZE8KtSCOjMJYvEhB2AgT+PsaGZmLMhP0MvMiqHne2o1LtUseu5ZPhNY7IAPoQ1YE85TpErqY40o9UY+N9cCvhgZ0OMqX/TuJwZrcFwZCRWikQG9IX2ryjoompCeeEJXp72qFABYRcuk+NeEyeYgrx7sdM16zpVPtXDsBSbR0O4y7t01d9ZOd2QIrzC3AWFTRgmfAsboltQcJK4nlRlEE9l6sSl9A8UCNnmsZQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o5SnA0CE5WE0DYoQ0WZDJz750LMmyzvFuu2y+EmfYeg=;
 b=crOLVa19StiYSNn5ajw5VT7naN7CmYL/crUocF+UqcCfZuTw6X6dAK/0x+nlUGCBMRAKlxs1ukj4LOn7ozbxND9pcZ8SFJDlAgMYrPTN6gFgvOUa2IfxNMLfwBDO3esfIQc6I4kK/iYqJABC5K/Kk05+4hymLv2UuTdd4n9cam8=
Received: from PA7P264CA0061.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2de::6)
 by DU0PR08MB8494.eurprd08.prod.outlook.com (2603:10a6:10:405::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:17:10 +0000
Received: from MI3PEPF0000848D.eurprd03.prod.outlook.com
 (2603:10a6:102:2de:cafe::7d) by PA7P264CA0061.outlook.office365.com
 (2603:10a6:102:2de::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:17:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848D.mail.protection.outlook.com (10.167.240.148) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VVy19mwongPF4SBv7xspmpy8pe2R2WpGiU81dTBbb8Zh/IL8dfWc+MzZO8La5Pf3iXdALtig3j3S4KrtKX+EkicRWMho7QwGIbkYuUmmumnSQM8j4XNMdwBkpVLr9rMVCAfVsX3fZQ9fzEnaqP1vcM/60PbpBM2CPXLAb1aiZ6wQveGM3OgeO2rXP4QOxU0fFFXh6WMDKVaXXL0QHv7AndixzSJ2vqgbgn7EWR8TrSlvq87bkrw7Uqf/bkstujI1mAqd9xuB+eevl1HMy0NYIofY/Wi9DGeU1wO+pAP1AZiU/7OROz1SEt+QK4xhBnyrts7ht+u72msA4wzCnHqFOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o5SnA0CE5WE0DYoQ0WZDJz750LMmyzvFuu2y+EmfYeg=;
 b=gAslt+cgBlKpv9EhZyZQZfS+1IRjrEbITBARjUnyWjxfa9UfmjTX2k5DgKH5H+BXZuewAQzjOoDv/KcfhAwCN+YHsG1krX+/E/yATZHdw6HfvJ+1kWxw2CY232CCE4SsFWwmtfY5MSBqrEpFe9keHfSgY39xoMnNh56FqOyaiVoD39ev6Xt+IBhClkyxUCby8OmK0z/t034UPWrU+DXPQG4okvzQu8UbVohiAxTxLAwpKM5J8D4+1NexdK61RV6rfrjSVRNS5dO1smTlCiEHU3bHuzoDhb3NzSZ0amk1v9rij6xrxmvurAJi1/+wtmlb9GRL8uRDAEkye1NVnr5BNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o5SnA0CE5WE0DYoQ0WZDJz750LMmyzvFuu2y+EmfYeg=;
 b=crOLVa19StiYSNn5ajw5VT7naN7CmYL/crUocF+UqcCfZuTw6X6dAK/0x+nlUGCBMRAKlxs1ukj4LOn7ozbxND9pcZ8SFJDlAgMYrPTN6gFgvOUa2IfxNMLfwBDO3esfIQc6I4kK/iYqJABC5K/Kk05+4hymLv2UuTdd4n9cam8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by GV4PR08MB847125.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:37 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:37 +0000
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
Subject: [PATCH v3 14/17] drm/panthor: Route HW component PM through access
 windows
Date: Wed,  9 Dec 2026 16:15:06 +0000
Message-ID: <20261209161518.3540772-15-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LN2PEPF000202DE.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::59b) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|GV4PR08MB847125:EE_|MI3PEPF0000848D:EE_|DU0PR08MB8494:EE_
client-request-id: d2d4e8d1-eb6e-435a-b75d-d2ef21bef5e6
request-id: 93af4aad-0328-4ad1-5958-08df560fcca1
X-MS-Office365-Filtering-Correlation-Id: 8773fe95-dec6-4559-712f-08df560fe0d0
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|261026140227099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261009223327099003|261009223027099003|261009221227099003|261102123227099003|261009220027099003|261009221727099003|261021123027099003|261021121427099003|18002099003|22082099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: p4GDnKzOw7DCAOAq1T2jNS+UseauNWgL75oqoxxB4Nwm/D4YerZh7dqbZZYUQb89TQreuK0Jffk38zM9TIHP31C/lrFpFZi44BTYpKS6R+ZZYiA1oV+f4LPfF6az51f8B0dWh/Tj46rc6oXKSr4ZyodbQe98M+wGygB92J3DhElJuC9yXsFFFEXzdBwLd7sVo5gXdJFqjkbAJkiTVUYai4g2MNSXcM8hb/tzAI7LWfvgotDZvOTrKjDj0x9hIQA9yL6zWMifNAjzRmHKY/+F97JrUL8vUE3VHuNDA9HLNPfU4YbG9/xynxQR59cwupIogE96Bo197CINf6L8Bk/B0DWCNdu+8u1cMdSU0plk2IISf8QCqRCTeoGqb01zlnHtDEl1Aw6HOogRX5/bjkHY2pXffKUpPXSjw5Vdw65YGMETAaEWWPzftO5Vhuw5kZzVpL+nLRcgmHJG1dZASCGlxs6tP5qs15+TnqO+er35pKem3GZnOy1LeYwMncKgmYIMUiLRu4Gt+iXyUB+8nWdd8oyKxIR3tyWag3Ca89opDFKjslEuLLx0GMZOrLx91m7s9kVDgkDIVXV/6S7HRX2gAVx4aqKkvpSAj2gcCEurqsU3pkfG50J1MUpdzz7ivmnAi0ucVxQoGktSuyFSfDnMIhHV3+DN9b//Gzoc/fZOjEQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261026140227099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223327099003)(261009223027099003)(261009221227099003)(261102123227099003)(261009220027099003)(261009221727099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: AzQnPNxx1EtuSDfBDygKsxq8qEWV3KAoASBPiSCum8teiFJ8nrFgCnLGJ0wFedywkqXmN7eu4QY6TCDtMsyyzSTKTp+weanZuWn9QaP1eza+KYoUZRGKVKGEKvYJ849lcUoedhU1luG6XUYk6GU7RvOTa4dhepcOoNNe+obCluAWYhXFTybIANl3J40HtaS5YMa25ugkckd5mNaFIBqpaLumeGKLjq+b9Lrx42v4WY4tOKPKqkxYXGeTJ4sSymkbDH04jYguiJexDUZdIr8MDXjqsUBXOHx+bJATN5VRTpMkFWzKg2+y4Moha2OUzwRrrvm83UKfWTQ0xiqAicpFKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR08MB847125
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000848D.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 93af4aad-0328-4ad1-5958-08df560fcca1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|82310400026|1800799024|36860700016|376014|35042699022|11063799006|18002099003|56012099006|6133799003|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261009223327099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261009221727099003|261009220027099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: YrDD3qvECPGQKgpzJkDcwCp+nUGqnPqfXE2pvRL5DJnQkKyYInbOZeW8eBGzwZR+C4UjF83FHUbvAxsR1naSLdYdzkylxyONEZACUDU6p4g3pG+kYGYDKxmw/y3nTGLFkfUElIqqCT3I48MDtlC68qhFgUkB1vpb5eYsG5wzMlH5xEbPCSGQda0BmTqRlZq9m/YdU39hLS77vDLLKQJYaAYDIgLGoJ6z5Siks9figaDjZx79t17Og3p+A8pMtl6GCqChh8qobt1LT2YfhQ8uC0pnocZcaciOZASkO8NWIlAVLnrf1j7gWjS1h+2I7yYqzgW5h+mllhSFUT2kmnce9qkO9dwv/HFVUwh9LIY4lIEHMjbe2Lc69uT4RTYLO4FkLeWv0gs9NrDaJn5bHiBNbd0lhLfJMXS8zjHLAIqrCZibaQbS7J7a0My3ACDvJYwSr/siyo/IYomh3O+uGhRnGkwP30fMz49qiLSieSFokb5o0wzd+07zjKI2CgXlOvz3Eg6AniNd2dNs2ggJl6aWnn/gKa7IPrDhGKcA2ZFJCEaeThpMcGoCXD12OonqQYj5T0SJilJ19x6JofIrw9u8F1lacbqjD9Ekp+cdY/6ayyEm6o1CTfj5iKxjbYSXBwhhpXPcqtoKxZHt8MRslAPQvEwxr3JEGR3oGlrf0qeS5EOqwGQhRUK1DR8daGAjO+DhwDCNAbQelSEJJ+2QEwqGuw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(82310400026)(1800799024)(36860700016)(376014)(35042699022)(11063799006)(18002099003)(56012099006)(6133799003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223327099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4fP8d8TM4vNs+o1ScPX1rtMvnI2xOsZJ0MdVADgD45+5nEH3L7ViPaSNfTRBd20tdzEVzAPNQk8mBb9gh0iJyxeatgtZ2fU6GJUeR34EjyZxgnpCCmHTvCzMYAMrHHXsTwUjhXt/FvMkcS13TlsUYMwJgZEIlsO/p5zz5EgeqajV7Qefr5RtgqiVPDhTlPpKGC1oqReJ07j5i5HeYJ/ujsW7PRUfLotrzXbnqE60Oe/xRstBL50U6g0pzTLsQNX0p89FKKGte/YgZwFnV9pu8rz0aLEkGAgEomKnmm5pErfN6SxOK0LyxZ7FKXUIOugnOFVK3qJ8oPOXjZRYvKYHTfflFnJ06RJBJOmSCE+3UbuPd2C6i0tX9xECCeTIIXELDmcxT3EKVjABYGDFWt3CTvIokTukVTUKA4Oh8RmpN/ooJ9Zjopzd7xPsd62Zbb3n
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:10.4168 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8773fe95-dec6-4559-712f-08df560fe0d0
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8494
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

Make access-window resume and suspend own GPU access when AW support is
present, while keeping the direct HW component PM path for older GPUs.

Defer post-yield cleanup to workqueue context, and make
panthor_device_resume_and_get() ensure that GPU access is obtained
before callers touch hardware.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v3:
- Recover from YIELDING on resume if the window is already closed and
  no WINDOW_CLOSED interrupt is pending.
- On device resume failure, mask the AW IRQ and disable msg retry work
  without waiting for the window to close a second time. Keep both
  enabled if GPU reacquisition fails while the device is active.
v2:
- Align with state lock changes.
- Fix case where autosuspend would not be triggered if tick_work drops
  its PM ref earlier and post_yield_work becomes the last PM ref holder.
- Fix case where post_yield_work could run after FW/MMU was unplugged.
- Wait for AW state transition before retrying runtime resume if -EAGAIN
  was received the first time around.
- Guard panthor_sched_resume against access if scheduler is not
  initialized or already torn down.

 drivers/gpu/drm/panthor/panthor_aw.c     | 165 +++++++++++++++++++++--
 drivers/gpu/drm/panthor/panthor_aw.h     |   6 +
 drivers/gpu/drm/panthor/panthor_device.c |   8 +-
 drivers/gpu/drm/panthor/panthor_device.h |  28 +++-
 drivers/gpu/drm/panthor/panthor_sched.c  |   3 +
 5 files changed, 196 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panthor/panthor_aw.c
index 67d2bf8f8c7a0..cd874e3758e49 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.c
+++ b/drivers/gpu/drm/panthor/panthor_aw.c
@@ -81,6 +81,9 @@ struct panthor_aw {
 
 	/** @msg_retry_work: Work to resend messages */
 	struct work_struct msg_retry_work;
+
+	/** @post_yield_work: Work to yield the GPU */
+	struct work_struct post_yield_work;
 };
 
 static bool panthor_aw_is_open(struct panthor_aw *aw)
@@ -88,6 +91,11 @@ static bool panthor_aw_is_open(struct panthor_aw *aw)
 	return gpu_read(aw->iomem, WINDOW_STATUS) & WINDOW_STATUS_WINDOW_OPEN;
 }
 
+static bool panthor_aw_irq_is_close_pending(struct panthor_aw *aw)
+{
+	return gpu_read(aw->irq.iomem, INT_RAWSTAT) & WINDOW_IRQ_WINDOW_CLOSED;
+}
+
 static void panthor_aw_state_set(struct panthor_aw *aw, enum panthor_aw_state new)
 {
 	atomic_set(&aw->state, new);
@@ -114,6 +122,66 @@ static int panthor_aw_state_wait(struct panthor_aw *aw,
 	return panthor_aw_wait_cond(aw, atomic_read(&aw->state) == target, timeout_ms);
 }
 
+static int panthor_aw_state_wait_transition(struct panthor_aw *aw, u32 timeout_ms)
+{
+	return panthor_aw_wait_cond(
+		aw,
+		(atomic_read(&aw->state) == PANTHOR_AW_STATE_READY ||
+		 atomic_read(&aw->state) == PANTHOR_AW_STATE_GPU_GRANTED),
+		timeout_ms);
+}
+
+static void panthor_aw_post_yield_work(struct work_struct *work)
+{
+	struct panthor_aw *aw =
+		container_of(work, struct panthor_aw, post_yield_work);
+	struct panthor_device *ptdev = aw->ptdev;
+	struct device *dev = ptdev->base.dev;
+	int ret;
+
+	scoped_guard(spinlock_irqsave, &aw->lock) {
+		/* Something else has progressed the state to READY. */
+		if (atomic_read(&aw->state) != PANTHOR_AW_STATE_SUSPEND_PENDING)
+			return;
+	}
+
+	/*
+	 * Ensure in-progress resume is completed and prevent future RPM suspend
+	 * to keep the clocks turned on when accessing HW registers.
+	 */
+	pm_runtime_get_noresume(dev);
+	pm_runtime_barrier(dev);
+
+	ret = panthor_device_suspend_hw_components(ptdev);
+	if (ret)
+		dev_warn(dev, "Failed to suspend hardware components.");
+
+	scoped_guard(spinlock_irqsave, &aw->lock)
+		panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
+
+	/*
+	 * schedule an immediate tick to re-evaluate if there is any additional
+	 * work. This will request access to the GPU again and if the driver has
+	 * gone idle, it will yield GPU access via the runtime suspend path.
+	 */
+	panthor_sched_resume(ptdev);
+
+	pm_runtime_put_autosuspend(dev);
+}
+
+static bool panthor_aw_schedule_post_yield_work(struct panthor_aw *aw)
+{
+	lockdep_assert_held(&aw->lock);
+
+	if (panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_GPU_GRANTED,
+				     PANTHOR_AW_STATE_SUSPEND_PENDING)) {
+		queue_work(aw->wq, &aw->post_yield_work);
+		return true;
+	}
+
+	return false;
+}
+
 static void panthor_aw_msg_retry_work(struct work_struct *work)
 {
 	struct panthor_aw *aw =
@@ -213,7 +281,7 @@ static void panthor_aw_handle_window_closed(struct panthor_aw *aw)
 
 	switch (atomic_read(&aw->state)) {
 	case PANTHOR_AW_STATE_GPU_GRANTED:
-		/* TODO: schedule cleanup */
+		panthor_aw_schedule_post_yield_work(aw);
 		break;
 	case PANTHOR_AW_STATE_GPU_REQUEST:
 		/*
@@ -347,6 +415,11 @@ static int panthor_aw_request(struct panthor_aw *aw)
 			timeout_ms = PANTHOR_AW_GPU_REQUEST_TIMEOUT_MS;
 			break;
 		case PANTHOR_AW_STATE_YIELDING:
+			if (!panthor_aw_is_open(aw) &&
+			    !panthor_aw_irq_is_close_pending(aw)) {
+				panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
+				goto again;
+			}
 			timeout_ms = PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS;
 			break;
 		}
@@ -416,6 +489,7 @@ int panthor_aw_init(struct panthor_device *ptdev)
 	aw->iomem = ptdev->iomem;
 
 	INIT_WORK(&aw->msg_retry_work, panthor_aw_msg_retry_work);
+	INIT_WORK(&aw->post_yield_work, panthor_aw_post_yield_work);
 
 	init_waitqueue_head(&aw->waitqueue);
 	spin_lock_init(&aw->lock);
@@ -443,6 +517,16 @@ int panthor_aw_init(struct panthor_device *ptdev)
 	return ret;
 }
 
+void panthor_aw_cancel(struct panthor_device *ptdev)
+{
+	struct panthor_aw *aw = ptdev->aw;
+
+	if (!aw)
+		return;
+
+	disable_work_sync(&aw->post_yield_work);
+}
+
 void panthor_aw_unplug(struct panthor_device *ptdev)
 {
 	struct panthor_aw *aw = ptdev->aw;
@@ -456,6 +540,7 @@ void panthor_aw_unplug(struct panthor_device *ptdev)
 	}
 
 	disable_work_sync(&aw->msg_retry_work);
+	panthor_aw_cancel(ptdev);
 }
 
 int panthor_aw_resume(struct panthor_device *ptdev)
@@ -463,23 +548,48 @@ int panthor_aw_resume(struct panthor_device *ptdev)
 	struct panthor_aw *aw = ptdev->aw;
 	int ret;
 
+	/* resume hw components directly if AW is not supported */
 	if (!aw)
-		return 0;
+		return panthor_device_resume_hw_components(ptdev);
 
 	panthor_aw_irq_resume(&aw->irq);
-	enable_and_queue_work(aw->wq, &aw->msg_retry_work);
+	if (atomic_read(&ptdev->pm.state) == PANTHOR_DEVICE_PM_STATE_RESUMING)
+		enable_and_queue_work(aw->wq, &aw->msg_retry_work);
 
+again:
 	ret = panthor_aw_request(aw);
+	if (ret)
+		goto err_out;
+
+	ret = panthor_device_resume_hw_components(ptdev);
 	if (ret) {
-		drm_warn(&ptdev->base, "Timedout waiting for GPU to be granted");
+		/* Yield GPU access if HW components failed to resume */
+		__panthor_aw_suspend(aw);
 		goto err_out;
 	}
 
-	return 0;
+	switch (atomic_read(&aw->state)) {
+	case PANTHOR_AW_STATE_SUSPEND_PENDING:
+		/*
+		 * WINDOW_CLOSED won the race. Suspend components before the
+		 * caller can disable clocks. post_yield_work will transition
+		 * state to READY after this PM transition completes.
+		 */
+		panthor_device_suspend_hw_components(ptdev);
+		ret = -EAGAIN;
+		break;
+	case PANTHOR_AW_STATE_GPU_GRANTED:
+		return 0;
+	default:
+		goto again;
+	}
 
 err_out:
-	panthor_aw_irq_suspend(&aw->irq);
-	disable_work_sync(&aw->msg_retry_work);
+	if (atomic_read(&ptdev->pm.state) == PANTHOR_DEVICE_PM_STATE_RESUMING) {
+		panthor_aw_irq_suspend(&aw->irq);
+		disable_work_sync(&aw->msg_retry_work);
+	}
+
 	return ret;
 }
 
@@ -490,11 +600,50 @@ int panthor_aw_suspend(struct panthor_device *ptdev)
 
 	/* suspend hw components directly if AW is not supported */
 	if (!aw)
-		return 0;
+		return panthor_device_suspend_hw_components(ptdev);
+
+	ret = panthor_device_suspend_hw_components(ptdev);
+	if (ret)
+		goto out_irq_suspend;
 
 	ret = __panthor_aw_suspend(aw);
 
+out_irq_suspend:
 	panthor_aw_irq_suspend(&aw->irq);
 	disable_work_sync(&aw->msg_retry_work);
 	return ret;
 }
+
+int panthor_aw_wait_transition_complete(struct panthor_device *ptdev)
+{
+	/*
+	 * This is only called from panthor_device_resume_and_get. If the error
+	 * condition with which this is called changes in the future, the return
+	 * value needs reconsidering.
+	 */
+	if (!ptdev->aw)
+		return -EAGAIN;
+
+	return panthor_aw_state_wait_transition(
+		ptdev->aw, PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS);
+}
+
+int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev)
+{
+	int ret;
+
+	if (!ptdev->aw)
+		return 0;
+
+again:
+	ret = panthor_aw_resume(ptdev);
+	if (ret != -EAGAIN)
+		return ret;
+
+	ret = panthor_aw_state_wait_transition(
+		ptdev->aw, PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS);
+	if (ret)
+		return ret;
+
+	goto again;
+}
diff --git a/drivers/gpu/drm/panthor/panthor_aw.h b/drivers/gpu/drm/panthor/panthor_aw.h
index 60d5c8b6c9afc..d1f43c4ba17e5 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.h
+++ b/drivers/gpu/drm/panthor/panthor_aw.h
@@ -35,8 +35,14 @@ int panthor_aw_init(struct panthor_device *ptdev);
 
 void panthor_aw_unplug(struct panthor_device *ptdev);
 
+void panthor_aw_cancel(struct panthor_device *ptdev);
+
 int panthor_aw_resume(struct panthor_device *ptdev);
 
 int panthor_aw_suspend(struct panthor_device *ptdev);
 
+int panthor_aw_wait_transition_complete(struct panthor_device *ptdev);
+
+int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index ba5252c27410f..f8549a1baef80 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -92,6 +92,7 @@ void panthor_device_unplug(struct panthor_device *ptdev)
 	 */
 	mutex_unlock(&ptdev->unplug.lock);
 
+	panthor_aw_cancel(ptdev);
 	/* Now, try to cleanly shutdown the GPU before the device resources
 	 * get reclaimed.
 	 */
@@ -325,6 +326,7 @@ int panthor_device_init(struct panthor_device *ptdev)
 	panthor_sched_unplug(ptdev);
 
 err_unplug_fw:
+	panthor_aw_cancel(ptdev);
 	panthor_fw_unplug(ptdev);
 
 err_unplug_mmu:
@@ -577,11 +579,11 @@ int panthor_device_resume(struct device *dev)
 			atomic_set(&ptdev->reset.pending, 0);
 		}
 
-		ret = panthor_device_resume_hw_components(ptdev);
+		ret = panthor_aw_resume(ptdev);
 		if (ret && ptdev->reset.fast) {
 			drm_err(&ptdev->base, "Fast reset failed, trying a slow reset");
 			ptdev->reset.fast = false;
-			ret = panthor_device_resume_hw_components(ptdev);
+			ret = panthor_aw_resume(ptdev);
 		}
 
 		if (!ret)
@@ -650,7 +652,7 @@ int panthor_device_suspend(struct device *dev)
 		 * The end of the reset will happen in the resume path though.
 		 */
 		panthor_sched_suspend(ptdev);
-		panthor_device_suspend_hw_components(ptdev);
+		panthor_aw_suspend(ptdev);
 		drm_dev_exit(cookie);
 	}
 
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index fd7787a5ddffe..7587b77d24cd9 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -20,6 +20,7 @@
 #include <drm/panthor_drm.h>
 
 #include "panthor_device_io.h"
+#include "panthor_aw.h"
 
 struct panthor_aw;
 struct panthor_csf;
@@ -459,7 +460,10 @@ int panthor_device_resume_hw_components(struct panthor_device *ptdev);
 
 static inline int panthor_device_resume_and_get(struct panthor_device *ptdev)
 {
-	int ret = pm_runtime_resume_and_get(ptdev->base.dev);
+	int ret;
+
+again:
+	ret = pm_runtime_resume_and_get(ptdev->base.dev);
 
 	/* If the resume failed, we need to clear the runtime_error, which
 	 * can done by forcing the RPM state to suspended. If multiple
@@ -473,8 +477,26 @@ static inline int panthor_device_resume_and_get(struct panthor_device *ptdev)
 	 * succeeded. Given resume errors are not expected, this is probably
 	 * something we can live with.
 	 */
-	if (ret && atomic_cmpxchg(&ptdev->pm.recovery_needed, 1, 0) == 1)
-		pm_runtime_set_suspended(ptdev->base.dev);
+	if (ret) {
+		if (atomic_cmpxchg(&ptdev->pm.recovery_needed, 1, 0) == 1)
+			pm_runtime_set_suspended(ptdev->base.dev);
+
+		if (ret == -EAGAIN) {
+			ret = panthor_aw_wait_transition_complete(ptdev);
+			if (ret)
+				return ret;
+
+			goto again;
+		}
+
+		return ret;
+	}
+
+	ret = panthor_aw_ensure_gpu_access(ptdev);
+	if (ret) {
+		pm_runtime_put_autosuspend(ptdev->base.dev);
+		return ret;
+	}
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index a9863070ea0b2..56ba3cb225661 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -2889,6 +2889,9 @@ void panthor_sched_prepare_for_vm_destruction(struct panthor_device *ptdev)
 
 void panthor_sched_resume(struct panthor_device *ptdev)
 {
+	if (!ptdev->scheduler)
+		return;
+
 	/* Force a tick to re-evaluate after a resume. */
 	sched_queue_delayed_work(ptdev->scheduler, tick, 0);
 }
-- 
2.43.0

