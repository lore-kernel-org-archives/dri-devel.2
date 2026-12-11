Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5890F606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L94m5ua5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L94m5ua5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC8A6113508;
	Fri, 11 Dec 2026 16:08:29 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010030.outbound.protection.outlook.com [52.101.84.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42D99113508
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:12 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ROsgrfhzfTjGTxUxpW+d7A7+4U694Uu1qhTK02MyzkeFM+ujKgzeyM1JXhqnVGojzbaSMJT6IlznfN2LMCh0Hq6ELMTuG6fGXVGDdaowsN8S1SK8x9Eh9fr+dsRXYXGBn/z+4/rOA1cTb0qsm2O6uV3gA07wZ9gCWHzVMU6b3OjUk8EZXclTyXVexjBp3EjMGk0XYXh7+vJYw+l8xe5fOLPvhtTI3WXXOurQmHhxlt+mqH+8dedvStWzrOkPapegHtztORXbhudWWn4ESdi28+rzEkdZrBXD6f+BdYBEbdEG0ys+IAhe0tVbKtCVli2Lphc+8a7pkA7+K/pO7f3TGQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+RNh5tTMRKVLVky/nghEwfmxAHNDKUdPAvVlsbc84s=;
 b=jHNffoDF4deKlOLNllI0Pqa3xh+P3jn6JoKC2bKRqvzdFD5fgUN79uDaKQ1NDd1vCSVOiOd7icXym0MGau0dWI50CtmFTmilbSVrKQXdB8YVb0LMLF/1rUW05eTyxDb2zsA3UgnXsbheNg0123voj2XkEB81i1BputoqNdB/jn0MM12L4OWBBh+gQFJSEdV8kSqcdzbvvzy/6VsP1tlZCj1fmH5WevlXQeaSkOE/6qJLB2OblD98vxARPE1bRVDK7eTuh527gVeZrv8Z5dp87FeqXQ3CW+DibuQfIVRL4w6AKWXzmLoYApMlDJFybS0ZTD+Zp0QN1M1fljLdp5hsGg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h+RNh5tTMRKVLVky/nghEwfmxAHNDKUdPAvVlsbc84s=;
 b=L94m5ua5sbT48JYTQyHxHvJs//TNhhKGUy2aoAz49y+BPqqI3nBXJgBnm8HmaO7B07q8a1wePYSuEdDB+nxId1upVVa3jPZXo0fqa8ZpxqWQ4LL9LxgIOivz+Urm/s40hDlA/TBRxwm3idzpQKQ/SRw6aMqP3YIeQg202xaI+Cc=
Received: from AS4P191CA0003.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:5d5::18)
 by GV1PR08MB7684.eurprd08.prod.outlook.com (2603:10a6:150:63::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:08:02 +0000
Received: from AM2PEPF00070CF7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d5:cafe::1e) by AS4P191CA0003.outlook.office365.com
 (2603:10a6:20b:5d5::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM2PEPF00070CF7.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VS9kuQxdmPe5H/DAWrREYyQVYEnWGbvzhSh862QuSknNXkZoGiqey7u64L6Bvv6PkEBGccdAW3q83jn7RUua+9mNeYDGBzsSUFsNrQS8N8WAadzTQb7ekI0svwtSEM/OML569mLpYRcrA1tJX9wXWnLPKACb7TiZwwxpoWraLIJVw0W+mynRnvVqS9TUmdGbuwp3HQ7QClXgZxVbbJOQMD3KIvkBvnA8B3VHnpMvKvF4+l5w5ZR2PydRIk2i6Ou6B2jO31+WMwcOyf5ivtWM1vOp207LBVsJPEoNT+frH0l30CDGr1vCDRKBYNXrUZ+cJ3QIosORjjMXlLQr4MbJDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+RNh5tTMRKVLVky/nghEwfmxAHNDKUdPAvVlsbc84s=;
 b=eFIGn51En/WWW/8blwFbk1hkagqNKpNysrkvadl2XKnr2Il1SZlxQgJH6A1C0HpYvkqCCyScgmKNI1kK5Yn9YM2RR8vqyLMgKu7QIpX+TxhXadPTed15bY/BfPPCoXfK/3v795dbgYe/LZq6+eOIShvvQ119gJafMj2ECbLSEb3+1HYn+gcuCXZMbBCNwuqHDV6wcfPKIr1TK+QgdGaELCQr1MurSfX4FOpvMNYO/lOLBnYvoIbcqdi06cnFD7CvAoT1vT6E8W3jH8lZMNu3zH3jt8cvhB0Vw+wKZeCgTtJ6t3CUhTS0qVlYBjsT3ul7zMUJ3YU4L5p/EmrXQTqLIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h+RNh5tTMRKVLVky/nghEwfmxAHNDKUdPAvVlsbc84s=;
 b=L94m5ua5sbT48JYTQyHxHvJs//TNhhKGUy2aoAz49y+BPqqI3nBXJgBnm8HmaO7B07q8a1wePYSuEdDB+nxId1upVVa3jPZXo0fqa8ZpxqWQ4LL9LxgIOivz+Urm/s40hDlA/TBRxwm3idzpQKQ/SRw6aMqP3YIeQg202xaI+Cc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by DB9PR08MB6651.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:28 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:28 +0000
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
Subject: [PATCH v1 07/13] drm/panthor: Add partition creation support for
 v15-AE GPUs
Date: Fri, 11 Dec 2026 16:06:29 +0000
Message-ID: <20261211160642.652431-8-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR3P193CA0001.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:102:50::6) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|DB9PR08MB6651:EE_|AM2PEPF00070CF7:EE_|GV1PR08MB7684:EE_
client-request-id: a2167b57-d03e-4eb2-b6bd-70df415e8fb9
request-id: 203c17de-e57e-465c-84fa-08df57a0da87
X-MS-Office365-Filtering-Correlation-Id: 5134bb90-66f1-4823-3ed3-08df57a0eeb2
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|56012099006|11063799006|6133799003|261009221227099003|261009223027099003|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info-Original: uH2te/1zV4udw4zxccyaeamrqUX1OCVw10mOZcfZgwOMHH6AZnUYdswP7BjcCXIr/NM7TUQ134avdKEz1Tbw8OvOQipdMGEKJVI8hdHYiCoK/xTN7VB5R9AAafai1//wrl/WGKjHVrOrSmnTF/ErO8FcQGzGmbphC6JglDoLQMqniG5CsvMHHgutw9vafOlKFL7uswu3J4SmEUk4jnTFhyoJLIeHdrtk5ZUk+TuYuz0PVDWdw+CYbzvi3YIFq3naoNB4thWVEqKu1L7twtfAPH5j2HycUmfI4RlcNrfDtKsBDfdqtSAlJ5cM6A/r8sM9jA03H1bkzUoUD9yq82I8aFN3IeU40C/mJsRrjP23JqHSxnLDbAzY1FAIzAQKe1PZdIPzyk1P7x2AG3Om5G5/NvTgl228gt4NN6dsRSGzoGFy+C9R3EYxlBguV6ifClK7PSP34SE1/ufR62ydgtYUOdxSGG8WeQFzPt308Is4FIsaw0AjURw27gkK/sDpI8kGFNHGRraPIw9r0Py9+ebQZWBq8GnueDzIiapuedKcjAR978jCBRPTUbmZY2abfVOAYS0VNlEbW00TS18t1l9l11yQMNqdSanEOtFbh2wfCQuchFVknIOTVZKVT5Kwbs1ADJ0b/Aus7V6iTsRv0m20KE/xfLjll3CLYiboopCYPrs=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: SuUN7umV38KxUOl4L26YPHLac+cgHqVnt2WplzBmZytX7JbUDwSDXg10ay8ZsAsfFFq/XDKuOO6tOIBd7AwPQ8gLdyU69EJiX0EFKpPb+4AZGTHQcNkqFCau0ZkU7VtiFRe704bo4wKnZG2GrHufL1EMBSeJZKjxafIRkVU5ZTSQbJGCkMp//OHbw3V+/FaX0xdnJYW58d5Ynvni4MSdKH7QlD19KwBSxaJtZFkDhLqxXX/ab8U2Xu6H1ssrEAYgB8Rlol1eESiqCkq0c+/PEXotRgJngxALvepFQchZv/NyYt2RZwW/pJ5sH+ndYk8dpmnKA6zTq2jgcgv5f33vUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB6651
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM2PEPF00070CF7.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 203c17de-e57e-465c-84fa-08df57a0da87
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|82310400026|1800799024|36860700016|23010399003|376014|35042699022|11063799006|5023799004|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|10067099003|261009221227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: gP8/2l90SOlOOzT5s4cf0IqdwzsQU8ibUX7NI2jbVSJ18Xpga5bC/Swl2jpKsiItAp+SyVlf2ulaIsjVs4rSofCM8rEdFtg7OST6VkfxRa5uNuDGbLbJAaEvkoEEpeceKGnDvjLhj1kB8NBUIuT1Xgti9quWg60OIh2C6G7NxG4PSSUKWjrDrdok/FzNGPvu1qnG+q5KQVF8uZNp1CgpMeLTkEzR4t/+F/CdsiH3kKVZ3i33PPXKJBqqB1BdSz3hM2eRoM4Jy7pHJbLHjItZV/m2bXG8hWJlCtt4oFmvM5spC9Fs3ltbyFVFYofa1/oWZU8y4JGv/Q1es4JR9CtpNXUuPXFuYUC3HVq9A8SEWFe6v1BpgpyVoYAos5tCSWAA76nK6RwSL+pu3Ptesj8VS/YomOnnwSIUetXhyxKeKwEQPmpLi5/I2wpO46vyMu4znvJExvdgZnsWQnwsgGhO/TeJRbSgCs7PCKPllmUM/6JH+sMXVT7LSwTUgZnIl1cpUknX2nA/K+tf0S8PkHTevmGKI8Z8u/81bTUDazrlg58GhnZvQH4jySL/orbmytAkWorMKgtcoSF56lNk3vl5GhtXc79CzncNweJM1UVbjLbKIjyZXjA03NPgPf4ZYc10Ms0Z0qgoQ2WFNqICw8EAybowjFJCRseIqyic/HL/f6Q5uMGygX+4kOqdTbiswJbUxz0TPthZ1zG8gkMLz602bg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(35042699022)(11063799006)(5023799004)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(10067099003)(261009221227099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R0mw4eTZRQaD6Hu5LY0Jdtx8A8TQtA4DH3486XMY3t227Qj4KCkEcpjzy4b5KOBxvCf6qO6HO+IaQZlPiJVu9v7mQM3PdRDskh0s3DmlJVGSRYV/j+FNqqAA23bxbO2xCshvLwYqahOcrMLTCw24/8g7L0lJt5NXPphEiYMkx0w6Gv10VTxoTNvxDioHsJAQ24+gTubGC274Q1/suhe1kyn4y0f+GIe3KVIgQN47pRnvz8eld5uwhWKXKlcBNppp3gePJH5bAv8msKL0UR3KOysKUL4jh78wHgM5CtETW8oKEDX7IG+XjRf0MVXQntg4ixlSbelB2UH0WWcFQO51pn8ZKzWAyX9wfWJo3Sjfjc34puSkoySSb/e1qmWL/U7IzRJO5c5vYQBMvJGtVXT3ceNXPnoRg389NylnVRNoURN0zpgAqivvw89Gz9Q/JdG4
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:01.9950 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5134bb90-66f1-4823-3ed3-08df57a0eeb2
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB7684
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

Add create and deallocate support for AM partition controls on
partition-capable GPUs.

Track the assigned slice mask, restore partition state after runtime
resume when hardware has returned to INACTIVE, and reject window/yield
operations while a partition is inactive.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../arbitration/panthor_partition_control.c   | 243 +++++++++++++++++-
 .../arbitration/panthor_partition_control.h   |   6 +
 2 files changed, 247 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
index 104c75113fc4..9e8d3db0df7f 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -26,7 +26,9 @@
 #define     PART_STATE_WINDOW_OPENING		1
 #define     PART_STATE_WINDOW_OPEN		7
 #define     PART_STATE_WINDOW_CLOSED		8
+#define     PART_STATE_INACTIVE			15
 #define   AM_PART_STATE_WINDOW_GET(x)		FIELD_GET(GENMASK(15, 12), x)
+#define   AM_PART_STATE_SLICES_GET(x)		FIELD_GET(GENMASK(23, 16), x)
 
 #define AM_PART_COMMAND				0x100
 #define   AM_PART_SET_COMMAND(x)		FIELD_PREP(GENMASK(7, 0), x)
@@ -35,7 +37,10 @@
 #define     PART_CMD_YIELD_NOW			0x11
 #define     PART_CMD_CLOSE_WINDOW		0x20
 #define     PART_CMD_OPEN_WINDOW		0x21
+#define     PART_CMD_CREATE_PARTITION		0x30
+#define     PART_CMD_DEALLOCATE_PARTITION	0x31
 #define   AM_PART_SET_WINDOW(x)			FIELD_PREP(GENMASK(11, 8), x)
+#define   AM_PART_SET_SLICES(x)			FIELD_PREP(GENMASK(23, 16), x)
 
 #define AW_UNASSIGNED				-1
 
@@ -91,6 +96,12 @@ struct panthor_partition_control {
 
 	/** @last_cmd: Last sent command */
 	struct panthor_partition_cmd last_cmd;
+
+	/** @assigned_slice_mask: Mask of slices assigned to this partition */
+	u8 assigned_slice_mask;
+
+	/** @waitqueue: Event wait queue. Not IRQ safe */
+	wait_queue_head_t waitqueue;
 };
 
 static void partition_irq_suspend(struct panthor_partition_control *pc)
@@ -125,6 +136,17 @@ static u8 partition_aw_get(struct panthor_partition_control *pc)
 	return AM_PART_STATE_WINDOW_GET(state);
 }
 
+static u8 partition_slice_get(struct panthor_partition_control *pc)
+{
+	if (panthor_am_has_partitioning(&pc->am_info)) {
+		const u32 state = gpu_read(pc->iomem, AM_PART_STATE);
+
+		return AM_PART_STATE_SLICES_GET(state);
+	}
+
+	return BIT(0);
+}
+
 static int partition_state_wait(struct panthor_partition_control *pc, u32 state)
 {
 	u32 partition_state;
@@ -155,6 +177,11 @@ static void partition_command_write(struct panthor_partition_control *pc,
 
 static int yield_now(struct panthor_partition_control *pc)
 {
+	if (partition_state_get(pc) == PART_STATE_INACTIVE) {
+		dev_err(pc->dev, "%s: Partition INACTIVE", pc->name);
+		return -EINVAL;
+	}
+
 	guard(spinlock_irqsave)(&pc->lock);
 
 	if (partition_state_get(pc) == PART_STATE_RESET)
@@ -171,6 +198,11 @@ static int yield_now(struct panthor_partition_control *pc)
 
 static int yield_idle(struct panthor_partition_control *pc)
 {
+	if (partition_state_get(pc) == PART_STATE_INACTIVE) {
+		dev_err(pc->dev, "%s: Partition INACTIVE", pc->name);
+		return -EINVAL;
+	}
+
 	guard(spinlock_irqsave)(&pc->lock);
 
 	if (partition_state_get(pc) == PART_STATE_RESET)
@@ -192,6 +224,11 @@ static int window_close(struct panthor_partition_control *pc)
 	if (partition_state_get(pc) == PART_STATE_RESET)
 		return 0;
 
+	if (partition_state_get(pc) == PART_STATE_INACTIVE) {
+		dev_err(pc->dev, "%s: Partition INACTIVE", pc->name);
+		return -EINVAL;
+	}
+
 	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
 		return -EAGAIN;
 
@@ -210,6 +247,11 @@ static int window_open(struct panthor_partition_control *pc, u8 aw_id)
 
 	guard(spinlock_irqsave)(&pc->lock);
 
+	if (partition_state_get(pc) == PART_STATE_INACTIVE) {
+		dev_err(pc->dev, "%s: Partition INACTIVE", pc->name);
+		return -EINVAL;
+	}
+
 	if (partition_state_get(pc) == PART_STATE_WINDOW_OPEN) {
 		u8 cur_aw = partition_aw_get(pc);
 
@@ -231,6 +273,116 @@ static int window_open(struct panthor_partition_control *pc, u8 aw_id)
 	return 0;
 }
 
+static int partition_deallocate(struct panthor_partition_control *pc)
+{
+	const u32 cmd = AM_PART_SET_COMMAND(PART_CMD_DEALLOCATE_PARTITION);
+	int ret;
+
+	if (!panthor_am_has_partitioning(&pc->am_info)) {
+		dev_err(pc->dev, "%s: Device does not support partitioning",
+			pc->name);
+		return -EINVAL;
+	}
+
+	scoped_guard(spinlock_irqsave, &pc->lock) {
+		switch (partition_state_get(pc)) {
+		case PART_STATE_INACTIVE:
+			return 0;
+
+		case PART_STATE_RESET:
+			break;
+
+		default:
+			dev_err(pc->dev, "%s: Cannot deallocate with window open",
+				pc->name);
+			return -EBUSY;
+		}
+
+		partition_command_write(pc, cmd, pc->current_aw);
+	}
+
+	ret = partition_state_wait(pc, PART_STATE_INACTIVE);
+	if (ret) {
+		dev_err(pc->dev, "%s: Failed to deallocate partition", pc->name);
+		return ret;
+	}
+
+	scoped_guard(spinlock_irqsave, &pc->lock)
+		pc->assigned_slice_mask = 0;
+
+	return 0;
+}
+
+/**
+ * __partition_create - create partition with specific slices
+ * @pc: Partition control pointer
+ * @slice_mask: Bitmask of slices for the new partition. Must be contiguous.
+ *
+ * Checks partition state and writes the command create command. Callers should
+ * wait for the partition state to transition to PART_STATE_RESET before
+ * continuing.
+ *
+ * Return:
+ * * 0: Success.
+ * * -EEXIST: Partition already exists with the requested slices.
+ * * -EBUSY: Partition already exists with different slices.
+ */
+static int __partition_create(struct panthor_partition_control *pc, u8 slice_mask)
+{
+	const u32 cmd = (AM_PART_SET_COMMAND(PART_CMD_CREATE_PARTITION) |
+			 AM_PART_SET_SLICES(slice_mask));
+
+	guard(spinlock_irqsave)(&pc->lock);
+
+	if (partition_state_get(pc) != PART_STATE_INACTIVE) {
+		if (partition_slice_get(pc) == slice_mask)
+			return -EEXIST;
+
+		dev_err(pc->dev, "%s: Existing partition present", pc->name);
+		return -EBUSY;
+	}
+
+	partition_command_write(pc, cmd, pc->current_aw);
+
+	return 0;
+}
+
+static int partition_create(struct panthor_partition_control *pc, u8 slice_mask)
+{
+	int ret;
+
+	if (!panthor_am_has_partitioning(&pc->am_info)) {
+		dev_err(pc->dev, "%s: Device does not support partitioning",
+			pc->name);
+		return -EINVAL;
+	}
+
+	if (!slice_mask) {
+		dev_err(pc->dev, "%s: Cannot create partition with 0 slices",
+			pc->name);
+		return -EINVAL;
+	}
+
+	ret = __partition_create(pc, slice_mask);
+	if (ret < 0 && ret != -EEXIST)
+		return ret;
+
+	if (!ret) {
+		ret = partition_state_wait(pc, PART_STATE_RESET);
+		if (ret) {
+			dev_err(pc->dev,
+				"%s: Failed to create partition with slice mask 0x%x",
+				pc->name, slice_mask);
+			return ret;
+		}
+	}
+
+	scoped_guard(spinlock_irqsave, &pc->lock)
+		pc->assigned_slice_mask = slice_mask;
+
+	return 0;
+}
+
 static void partition_handle_reset_done(struct panthor_partition_control *pc)
 {
 	bool notify_stopped = false;
@@ -329,6 +481,33 @@ static irqreturn_t partition_irq_raw_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static int partition_control_restore_state(struct panthor_partition_control *pc)
+{
+	if (!panthor_am_has_partitioning(&pc->am_info))
+		return 0;
+
+	/*
+	 * Only attempt to assign slices if AM_PARTITION_STATE is INACTIVE
+	 * as this is indicative of a reset/power cycle. The slice mask will be
+	 * based on the slice_mask saved from the previous partition
+	 * creation/deallocation.
+	 */
+	if (partition_state_get(pc) == PART_STATE_INACTIVE) {
+		u8 assigned_slice_mask;
+
+		scoped_guard(spinlock_irqsave, &pc->lock) {
+			if (!pc->assigned_slice_mask)
+				return 0;
+
+			assigned_slice_mask = pc->assigned_slice_mask;
+		}
+
+		return partition_create(pc, assigned_slice_mask);
+	}
+
+	return 0;
+}
+
 int panthor_partition_control_suspend(struct panthor_arbitration *adev)
 {
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
@@ -347,11 +526,18 @@ int panthor_partition_control_resume(struct panthor_arbitration *adev)
 {
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
 		struct panthor_partition_control *pc = adev->pc[i];
+		int ret;
 
 		if (!pc)
 			continue;
 
 		partition_irq_resume(pc);
+
+		ret = partition_control_restore_state(pc);
+		if (ret) {
+			panthor_partition_control_suspend(adev);
+			return ret;
+		}
 	}
 
 	return 0;
@@ -367,7 +553,8 @@ void panthor_partition_control_term(struct panthor_arbitration *adev)
 
 		partition_irq_suspend(pc);
 
-		if (!pm_runtime_status_suspended(pc->dev))
+		if (!pm_runtime_status_suspended(pc->dev) &&
+		    partition_state_get(pc) != PART_STATE_INACTIVE)
 			if (!WARN_ON(window_close(pc) < 0))
 				WARN_ON(partition_state_wait(pc, PART_STATE_RESET));
 	}
@@ -377,21 +564,34 @@ static int partition_ensure_reset(struct panthor_partition_control *pc)
 {
 	int ret = 0;
 	int count = 0;
+	u32 target_state = PART_STATE_RESET;
+
+	if (panthor_am_has_partitioning(&pc->am_info))
+		target_state = PART_STATE_INACTIVE;
 
 again:
 	if ((count >= PART_ENSURE_RESET_RETRY_COUNT) &&
-	    (partition_state_get(pc) != PART_STATE_RESET))
+	    (partition_state_get(pc) != target_state))
 		return -ETIMEDOUT;
 
 	count++;
 
 	switch (partition_state_get(pc)) {
+	case PART_STATE_INACTIVE:
+		return 0;
 	case PART_STATE_RESET:
 		/* clear any remnants of this operation */
 		gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_CONTROL_IRQ_MASK);
 		pc->closing = false;
 		pc->last_cmd.aw_id = AW_UNASSIGNED;
 		pc->last_cmd.cmd = 0;
+
+		if (panthor_am_has_partitioning(&pc->am_info)) {
+			ret = partition_deallocate(pc);
+			if (ret)
+				return ret;
+		}
+
 		return 0;
 	case PART_STATE_WINDOW_OPENING:
 		ret = partition_state_wait(pc, PART_STATE_WINDOW_OPEN);
@@ -535,3 +735,42 @@ int panthor_partition_control_yield_idle(struct panthor_partition_control *pc)
 {
 	return yield_idle(pc);
 }
+
+int panthor_partition_control_create_partition(struct panthor_partition_control *pc, u8 slice_mask)
+{
+	int ret;
+
+	ret = pm_runtime_resume_and_get(pc->dev);
+	if (ret)
+		return ret;
+
+	ret = partition_create(pc, slice_mask);
+
+	pm_runtime_put_autosuspend(pc->dev);
+
+	return ret;
+}
+
+int panthor_partition_control_deallocate_partition(struct panthor_partition_control *pc)
+{
+	int ret;
+
+	ret = pm_runtime_resume_and_get(pc->dev);
+	if (ret)
+		return ret;
+
+	ret = partition_deallocate(pc);
+
+	pm_runtime_put_autosuspend(pc->dev);
+
+	return ret;
+}
+
+u8 panthor_partition_control_get_assigned_slices(struct panthor_partition_control *pc)
+{
+	if (!panthor_am_has_partitioning(&pc->am_info))
+		return BIT(0);
+
+	scoped_guard(spinlock_irqsave, &pc->lock)
+		return pc->assigned_slice_mask;
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
index 9a688d7bbdb1..a63a989cfb03 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
@@ -26,4 +26,10 @@ int panthor_partition_control_yield_now(struct panthor_partition_control *pc);
 
 int panthor_partition_control_yield_idle(struct panthor_partition_control *pc);
 
+int panthor_partition_control_create_partition(struct panthor_partition_control *pc, u8 slice_mask);
+
+int panthor_partition_control_deallocate_partition(struct panthor_partition_control *pc);
+
+u8 panthor_partition_control_get_assigned_slices(struct panthor_partition_control *pc);
+
 #endif
-- 
2.43.0

