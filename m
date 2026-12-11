Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8280A606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GxKjmDqG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GxKjmDqG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA4F210EE5D;
	Fri, 11 Dec 2026 18:25:22 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010066.outbound.protection.outlook.com [52.101.84.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E155610EE60
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:25:11 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=S9k1XGSbSvqAJG/b1tlZgSBeaI3UP9xhkL9mc+k9dPjIv3ftshWRyb10ZELifRd0oNIX9A+O8/gfHtWz5Nkf6USgZjubamU1K/9xshYdfA7Clpq99vsNa55rwUlhlDjvm/5uDtxa9hLAcIC5DHl9q9Xbybw7IlH1Ab+/ZOu21lvA9IsE2nO/doPHl+JPIayf/aLARd9CRkV+AGdG79gkrLoKL4Q/k5yEUeYpAhWc1MDMz5QzdT8nf0/jULlaqvgFo5FbblN7LMEJ2cngYij5IzkuDKFwRWnRjNh2IJ2ombiReLCXAHy5EWYzrYCA1aatRJB6R+jOYj/dtIDsdm3W4A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DoyqitlDs6ILFFyMVXdvd+x54yojTs+O/SgDpUN004E=;
 b=O6ryU+Ztj4txL9rWYDM+5y98Y3UrmxbCcSoQnCcnP83cLsqYtXz/xQSUGx6d1I2qbaqXEqd2UaYeLHOMZco3Ql/N6Ip6+9Tw2Yt0xguG3CgT2CfB/G8/bCcOyx596nJm/vG9eGByyHzIOzs/3OrExeoO0wmQ00Q3ccqFbDTDo1mmq7nbZg2KrXXjfhYkm/i/gdjh0m8LmeMFrNsciIVcmsNJ7OomJMa2huqE0OCdpFp5nWBYZ9O3lkN4wfG6ns2izTAOtvQFK+XyFgoLfx6Tu0Nof3QvsxK9idB+xkv7NeMmZmbI1VAaTXUJ/QZzkPrIQF2guzOmVpt1F2qo91uDVA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DoyqitlDs6ILFFyMVXdvd+x54yojTs+O/SgDpUN004E=;
 b=GxKjmDqGgZF+165whcXgQ82z/LV0yMlL7PyoclDhdvRspzw9DcvbQrLjzpZau2CF0XmYL88EMWc6dAb/JIwMSyegzySspubsO6066wybhZ4QGTdhtbV30Uf9hkRqm7NgCgC2f9WNsb7BdzJGvuXG5ipOaZqxR+OLsHVfcjC+SJo=
Received: from VIUP296CA0141.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:34c::19)
 by AM0PR08MB11702.eurprd08.prod.outlook.com (2603:10a6:20b:740::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 18:25:06 +0000
Received: from ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
 (2603:10a6:800:34c:cafe::93) by VIUP296CA0141.outlook.office365.com
 (2603:10a6:800:34c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 18:25:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6B6.mail.protection.outlook.com (10.167.241.69) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 18:25:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s6a54PqYF7xFwwvLVlqkx3vAzS4XDcYPsuHLssW8xWQkF3tWwg4sm7pXSB9h/HdnUeXNcRRG6nQ4hdhadUBWffClESXAeS7MDNw3L1QCdDoqAvxG7iMFfoa2GwqdSOGkoaiGcZn/wpWdbxIDKtUA0MkQ9weqXroWq9o26hI6AyqLkCDtbRwjS/Zi+gKUxTYh5ie9YOki76rurZUmqSz9gDH99VRcWLyhd4LfzElLvDFyiYFWTBuQOCzIZN3Bku6p9zs2/osStT6tYqzy6T1mjW7d3ngr/R8tTyI6ErUq53Qzu67Ne1rpNIWuYprVHCBw1ZbOjl28+c4S3HpxZ4R1Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DoyqitlDs6ILFFyMVXdvd+x54yojTs+O/SgDpUN004E=;
 b=BbxpGEjwhM9Nn9A8srN6UCxbg9U+ISXJK+f7KUsRAXbW4N7YPoiHQxIRAlTEX8BOkas/JXDDFcIhlzXNPissFH75r613rbz0XrBdiZ/EVsI8JrAMahpmKMs4X/jbDOnnXV8LTbGsiYj47zPf3bUJ6ofHVU5IqE52FcT6M4aCAM3BgQxxPA123Z7xhaKUzuSAUDEoXi/mO8j+/3OWqqgi0Tc+4P5H6sPAFy+QIptJt2l9Mg74ttFH/zeWkB1mD7p19ttdrdiM7gml8LEQF7iVi4hoHX3ZucbLAYBo/uIj80aYojRn/bu0xekxAIaubFoaHd0CusNIX547J9QyGNe64w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DoyqitlDs6ILFFyMVXdvd+x54yojTs+O/SgDpUN004E=;
 b=GxKjmDqGgZF+165whcXgQ82z/LV0yMlL7PyoclDhdvRspzw9DcvbQrLjzpZau2CF0XmYL88EMWc6dAb/JIwMSyegzySspubsO6066wybhZ4QGTdhtbV30Uf9hkRqm7NgCgC2f9WNsb7BdzJGvuXG5ipOaZqxR+OLsHVfcjC+SJo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM9PR08MB6052.eurprd08.prod.outlook.com (2603:10a6:20b:2d5::15)
 by DB4PR08MB8008.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 18:24:30 +0000
Received: from AM9PR08MB6052.eurprd08.prod.outlook.com
 ([fe80::5ba6:c70c:1cd:48cd]) by AM9PR08MB6052.eurprd08.prod.outlook.com
 ([fe80::5ba6:c70c:1cd:48cd%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 18:24:30 +0000
From: Lukas Zapolskas <lukas.zapolskas@arm.com>
Subject: [PATCH v9 0/3] drm/panthor: Performance counter implementation
 with single manual client support
Date: Fri, 11 Dec 2026 18:23:57 +0000
Message-Id: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAL0/HGsC/4XNSw6CMBSF4a2Qjq1pL5SHI/dhHJRykZrQklsgG
 sLepThgpsOTnHz/wgKSxcAuycIIZxusd9uoTgkznXYP5LbZNgMBuVBQ8UG7sfPEB6TWU6+dQW7
 85EakwFWVNaghKwzUbCMGwta+dv52/+4w1U80YzTjo7Nh9PTe+3MRf3tKCil/p+aCCy7BpJBVS
 uTQXjX1Z+N7FkNzeVAS8j9UuVE5Fk0t0KRpqw5qXdcPLXCCIiMBAAA=
X-Change-ID: 20260529-panthor-performance-counters-594dea247c2b
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 nd@arm.com, rust-for-linux@vger.kernel.org, 
 Mihail Atanassov <mihail.atanassov@arm.com>, 
 =?utf-8?q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: LO4P265CA0092.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bc::13) To AM9PR08MB6052.eurprd08.prod.outlook.com
 (2603:10a6:20b:2d5::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB6052:EE_|DB4PR08MB8008:EE_|ZR1PEPF0000E6B6:EE_|AM0PR08MB11702:EE_
client-request-id: 0347af84-5a53-4079-847a-8999c0515745
request-id: c255e1ed-b2d7-4460-2f9c-08df57b3ff1e
X-MS-Office365-Filtering-Correlation-Id: 93f3e312-c0e9-472b-ba6b-08df57b41471
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|7416014|11063799006|18002099003|56012099006|6133799003|3023799007|13003099007|921020|261021121427099003|261022075727099003|261021123027099003|260925021911599003|260925021311599003|260925022911599003|10067099003|261028144727099003|261026121527099003|261009223027099003|261026140227099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info-Original: QIx0fTjIQlckocj8GljKj1dfEXtWTGVvEBYA95gmDcvM15jIqgeOxhDqdFf2EK7CYPLKm0MT3X3JTAY8DC7utCveyR0bEbgdQYJjsVPDA9YrEjM/0/LBBZIw+5a9QQfb2hj7rfjjVRvLa4705oGTU64tnb86PloJ3ERmBZoSXG1woz3jDo5EKQn/dM6Cm4wZ9OH7CbLWD8jbjdoXI9BnF6fOU8KDOgxzSYTnRIaJLH2de6vIK3wVd5M6ZShbhLY4WoxMI9aI5yCBisYMtgbJbkw+ol94SS3rXuxIi5Gd712OT5c2I0YA9Nsf2A71f0WwFoWk1blllYbkRa7gRmzkL837EExaMTVCAEEaJyVJ5RlbLq3ilAFYhTKzA9UAxHhZ3oHe0AkVIOQ/iOrnXotOBnXqQY8WGDTnRUqy1ZT2ZlMf/U0Gn0NqM7sA9aPzIHAv565U6SnOyt3HPezbhag72ya2TbFTVo59qQ1vPzgiblF//W1sffdmAO3bBl6heTljVg5gNLZ1XFDD0jw8LlyVLEzxceEtZ4mnQqSWcj5qziv6D44T/w4DPLSR0AfebpKesaov48pL90ZtQjjnLtK+/cjJWk4B0xees/o6K43n40j6Dk2TW8cDdTG7l2vQX+5rGDjagYuw3pqk9uUv5CNOAySmuBDQJ0Vj/7/aN00ipqo=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(11063799006)(18002099003)(56012099006)(6133799003)(3023799007)(13003099007)(921020)(261021121427099003)(261022075727099003)(261021123027099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: MY1Y/OgOPQk7UhWdHDApeTcWFZ4c6PG91LSOifVabp2ic26Tu6rH0zbcRrhSUZmglB8zcKqF3t2YQF63dJ1zaezrgBAAH8rIDy5QhyMnZswjVvk+5RUodL8NIAWY4F9zueAOx8Mrv7dnQrnTTQMjrHYjYX5doZjDmDNLzo69OCHATk88spOKOISIzc4arFNDL/ijHDvaBJPaDQZjHotuiPIldLdntmWKYwr3qtilIDHx68hIrmyEWMKrGEaQqzzBh9WHkSsSSsP5j0lbnc9nof2O3S/cHerZLRusqmq/SuR3nkj3nyImBqQBrPzVRX9vyEEnQcfui9jrZFMgnHrYVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR08MB8008
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c255e1ed-b2d7-4460-2f9c-08df57b3ff1e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|35042699022|376014|7416014|14060799003|82310400026|18002099003|921020|10067099003|260925021911599003|260925022911599003|260925021311599003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 0hxoOfmFrld3RnvhmkSYozxaIXpQu659fN2pjGHZtKpLizrQCpTMzQY77xi8pP7QH0DE+EJ06EaS+9s3rfRxRv+dXz30IHBXuhOBHEhXlb76AI5G63O2dkigDjoLPrUv5CWQavvPP0yUl1BoR8TOGsdv9VCsrYmYjCl41noxjdf7NQbc0OsJj/7Ikv1WqqaqYxdbwCL+q1CPWHLGN6TtLkUxYnAkcAFHJciaGEHKOSZwo7FJ+l7c+q/dK7pGG9uhgmGo3z2rMWLLnxxASqMCTiVaRbrJuw2PIrJwXxhcpwGwL+bPtkgTsl4lCkuMK2rOcQC/bJOtK6cdxMqebrjPK9PWBpC+zHhiPZHLb3rjF9WJ1bHeEfeyIJrHZqc8Douh3XwH8GQSYwrWAGSq7KCuWua8uwljm7ibQO1ugu9JPk4p+uyB4EGrH01xHIVZmzhKInSsdK5vNvLPUp8gsDpEru/V3XP3uglQ4j2iY0W/IwFfVON2FbZr4Wwtf7vH81PBDkpBHHgLEJz7VKRV2eLNAIvQ8PcIbYKwvGR3yCd7OEna7TahacUZwZoXl3NKUYwHFcu5y21jKzrB2R+jIG60ATkN+3RjBin/eB3qSCnL3L+usq83VzhzCZFE6phzUepYrr3njdbziXEZ3xuFezR+YoGJLGUfU/z/fi3Z7fB/za2NEor/Uear3DsFgb/Gjm71
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(35042699022)(376014)(7416014)(14060799003)(82310400026)(18002099003)(921020)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3cSd7txPWeSfNRGjzAVrvqPn7KPZ3InZ415BG0iDGh79WnkPlUHXybMFHnAtSuk+vJOa69x/FukqGyJXxcEn+ReUoPwylTktYdZMDG6VXZ8nt0dfMxdeBHjTpAVadjTx9e32/P3fXL3XeYEK18aeN793uzKBBfNVFsk6JFJeLSvewbpaEtmG6fiWLp8mwZNOH3tAPl8qh7s3yFa6a+CdpTC5FJU+Vg7ScpNpKsajt5X1AeT37x4108NKWxn8CbuvaH7AZqGXkeLyYjLLIkcnHx141sckhyQTEocuRs7ZwEJveHhQtaj/O6wKbf8LEEknGH830vIJrcDqPx3zB9MAuRdInkr+rkEf7iK/pFXMYWRzT7iPQfK3xpT1k6TNEk2BxJDWNA7OkQEOB6VpFTBCOnxUpy1scfJbyabBYLsNPJKA6MHihIUpPEI+GpeOH3yd
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:25:05.6990 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93f3e312-c0e9-472b-ba6b-08df57b41471
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6B6.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR08MB11702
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This patch set implements initial support for performance counter
sampling in Panthor, as a follow-up for Adrián Larumbe's patch
set [1]. In response to follow-up comments on v6, uAPI features that
were not being populated in the original series are now dropped, leaving
only the features necessary for the initial implementation.

The Mali performance counters are controlled via a global firmware
interface to point to a buffer that contains samples of either 64 or 128
32-bit counters per block instance. Each of the block types has its own
32-bit enable mask, allowing for finer-grained control of which counters
are emitted. The size of the sample is dictated by the sum of the
FIRMWARE_SIZE and the HARDWARE_SIZE fields, but neither the FW nor the
HW provide sufficient information about what block types are present at
what offsets. This information is architectural, and may change between
different major versions, as well as different firmware revisions.

To work around the instability of the counter block layout, the kernel
maintains its own offset table per GPU, and provides that via
additional block headers inserted into the data. This enables old
userspace clients to interpret a buffer copied over directly from hardware,
and lets users like libGPUCounters[2] embedded in an executable retain some
level of support for counter sampling without being updated.

The following performance counter implementation supports a single
userspace explicitly requesting samples via ioctl, and managing the
consumed samples via a ring buffer and a set of control indices. The
user client passes in the resources to create a session, at which point
they can explicitly enable or disable sampling via the
PERF_SESSION_START/PERF_SESSION_STOP ioctls.

Samples are requested via an explicit PERF_SESSION_SAMPLE ioctl. When
the request round trips back to the KMD, an eventfd is signaled for the
user indicating that the sample is complete and can be found in the
shared user/kernel ring buffer.

Existing performance counter workflows, such as those in game
engines, and user-space power models/governor implementations
require the ability to simultaneously obtain counter data on the same
driver. Though this is not enabled out of the box, handling for multiple
sessions sampling at different cadences is added via the sample
accumulation handling.

Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/35024

Changes in v9:
- Iomem buffers are now not permitted for either the ring buffer or the
  control indices
- The control BO now requires DRM_PANTHOR_BO_WB_MMAP
- The session handle is now returned via a field in the ioctl struct
- Simplify __free(session_put) calls
- Remove a redundant STOPPING check
- Use the named max value for FW ring buffer slots
- Use the FW ack/req bits to check for on-going samples instead of using
  a kernel-side flag.
- Fix 32-bit builds by using the appropriate format strings, dropping
  modulo operations in favor of mask checks, and using atomic64 operations
  for the shared ring indices.
- Use the raw CSHW timestamp for every output block (in case of blocks
  that do not emit timestamps)
- Clear counters outside the session's requested enable mask.
- Drain samples when disabling firmware sampling, pause firmware event
  handling for reset and suspend, and requeue the worker after restart.
- Release pool references in one pass and then proceed based on whether
  perf is still available or not.
- Use panthor_device_resume_and_get() for session creation.
- Link to v8: https://patch.msgid.link/20261126-panthor-performance-counters-v8-0-6e7db0ec33f5@arm.com

Changes in v8:
- Consolidated the series into three patches.
- Converted bitmaps to use DECLARE_BITMAP directly.
- Documented session_try_start and session_try_stop return values.
- Added overflow checks for the user_sample_size.
- Reworked session destruction order.
- Reset session state on start.
- Added graceful failure for perf registration.
- Documented interface use and memory barriers
- Fixed ring buffer size wording in the uAPI docs, and relax user buffer
  size requirements
- Link to v7: https://patch.msgid.link/20261011-panthor-performance-counters-v7-0-12c32495062f@arm.com

Changes in v7:
- Move the perf commands into their own ioctls
- Moved session tracking to the pfile
- Fixed padding on uAPI structs
- Removed the sampler abstraction
- Moved new registers to a separate commit
- Drop the offset argument for session creation
- Drop the count of enabled clients, using the session_list directly
- Removed the r-b's due to significant changes in the patches
- Added check for CAP_PERFMON on session setup
- Fixed architectural handling of prfcnt_en
- Link to v6: https://lore.kernel.org/dri-devel/20251215171453.2506348-1-lukas.zapolskas@arm.com/

Changes in v6:
- xa_erase -> xa_delete to fix up dangling session issues
- Move setting user data into request callback to avoid setting it on error
- Embed the enable mask into the sampler
- Added helper for sample_enable and sampler_disable to eliminate duplicate checks
- Drop PM reference on session enable failure
- Drop the panthor_perf_em_zero function
- Added R-b's for the first several patches
- Added reading of the PRFCNT_FEATURES register on supporting architectures
- link to v5: https://lore.kernel.org/dri-devel/cover.1753449448.git.lukas.zapolskas@arm.com/

Changes in v5:
- Started re-using perf info size fields instead of
  recomputing the size where needed
- Removed panthor_file pointer to the drm_file
- Fixed ordering of subsystem unplug on init failure
- Using the kernel struct size to allocate memory for user-passed
  uAPI struct.
- Inlined panthor_perf_sampler_{suspend,resume} into
  panthor_perf_{suspend,resume}
- Inlined
- Updated all callers of CIRC_SPACE_TO_END to use CIRC_SPACE
  for correct ring buffer wraparound.
- Free the session and sampler enable maps on termination
- Drop the return values from panthor_perf_{suspend,resume}
- Update userdata and end timestamp on accumulation
- Removed the ptdev checks on suspend and resume paths
- Link to v4: https://lore.kernel.org/dri-devel/cover.1747148172.git.lukas.zapolskas@arm.com/

Changes in v4:
- Added sample size to the uAPI.
- Clarified the bit-to-counter mapping for enable masks.
- Fixed IRQ handling: the PERFCNT_THRESHOLD and PERFCNT_OVERFLOW
  interrupts can be handled by checking the difference between the
  REQ and ACK bits, whereas PERFCNT_SAMPLE needs external data to
  validate.
- FW ring buffer indices are now only wrapped when reading the buffer
  and are otherwise left in their pre-wrapped form.
- Accumulation index is now bumped after the first copy.
- All insert and extract index reads now use the proper, full-width
  type.
- L2 slices are now computed via a macro to extract the relevant
  bits from the MEM_FEATURES register. This macro was moved from
  the uAPI due to changes in the register making it unstable.
- Consistently take the sampler lock to check if a sample has been
  requested.
- Link to v3: https://lore.kernel.org/dri-devel/cover.1743517880.git.lukas.zapolskas@arm.com/

Changes in v3:
- Fixed offset issues into FW ring buffer
- Fixed sparse shader core handling
- Added pre- and post- reset handlers
- Added module param to control size of FW ring buffer
- Clarified naming on sampler functions
- Added error logging for PERF_SETUP
- Link to v2: https://lore.kernel.org/dri-devel/20241211165024.490748-1-lukas.zapolskas@arm.com/

RFC v2:
- Link to v1: https://lore.kernel.org/lkml/20240305165820.585245-1-adrian.larumbe@collabora.com/T/#m67d1f89614fe35dc0560e8304d6731eb1a6942b6

[1]: https://lore.kernel.org/lkml/20240305165820.585245-1-adrian.larumbe@collabora.com/T/#m67d1f89614fe35dc0560e8304d6731eb1a6942b6
[2]: https://github.com/ARM-software/libGPUCounters

---
Lukas Zapolskas (3):
      drm/panthor: Add perf setup and session management
      drm/panthor: Implement performance counter firmware sampling
      drm/panthor: Expose performance counter queries and ioctls

 drivers/gpu/drm/panthor/Makefile           |    1 +
 drivers/gpu/drm/panthor/panthor_device.c   |   15 +-
 drivers/gpu/drm/panthor/panthor_device.h   |   12 +-
 drivers/gpu/drm/panthor/panthor_drv.c      |  128 +-
 drivers/gpu/drm/panthor/panthor_fw.c       |    7 +
 drivers/gpu/drm/panthor/panthor_fw.h       |    7 +
 drivers/gpu/drm/panthor/panthor_gpu.c      |    5 +
 drivers/gpu/drm/panthor/panthor_gpu.h      |    2 +
 drivers/gpu/drm/panthor/panthor_gpu_regs.h |    4 +
 drivers/gpu/drm/panthor/panthor_perf.c     | 2064 ++++++++++++++++++++++++++++
 drivers/gpu/drm/panthor/panthor_perf.h     |   38 +
 include/uapi/drm/panthor_drm.h             |  482 +++++++
 12 files changed, 2761 insertions(+), 4 deletions(-)
---
base-commit: 97429bac371273886238bfcf63d78e7405cacb46
change-id: 20260529-panthor-performance-counters-594dea247c2b

Best regards,
--  
Lukas Zapolskas <lukas.zapolskas@arm.com>

