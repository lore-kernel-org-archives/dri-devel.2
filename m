Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0641606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=SdruKkTy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=SdruKkTy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47BD81134FF;
	Fri, 11 Dec 2026 16:07:52 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011059.outbound.protection.outlook.com [52.101.65.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 741B41134F6
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:07:40 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=mhAv5ywtJFj4cQs3eOphkrgx/cpeT0L29Z2i+17ZrC+fqmLZL5DPlmocGWkk3EEBq1o7/snIS67ql/cs9Qe0s5hZvLLED9wPR5JauvOP13OebUB+I76TvJ8x02IzdUo7AfLYyT3w4PCbQ9UM9b2lGzYYtXlXoQR7mbiPDH5btNbtJYEpDfvBQjfPf3JWelbeVY+0Q6wuTzYDRcUebAWZ41omN0AS1Yps16Zu6Gq7jZbTKFbg/fxIhXKikr5fB0lCv1a0x/D3uIleqV6tYSz9KZo4f3ZMiRBpE30oq8V+B5JICdCnFUNOSJTECNuRV+1O8UvV2RpS6t3o+COyumqv4w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lyci8yrQdayU+mJruWEq/9znp7KR2gis8tRyYCUiQBY=;
 b=v5zdRl0eTIyaQcqS+IaZ9rTsWOTGoQZ3BALIIyRw2GXa94x4u5iok4ifX32+TYl85L25L1kvc+GMLBreWd1wn3s+3x0uwJ5Sv88AAtToa8hK7iLlQ0gYxVk1337J4btJfYWLA5dOx1TcYri37fk7vdoixR06eDm8OIUfAg/8pmQ5IeocNjnGqLeo0vqihz9Y5DeivCHbylnFBgLimpfrcl0Jt6G5LC2QhcBkINaq2zxqXLgqlcGmAHP0OA/J+J1YmX93rp+v2aNAH1F9H0LovDGiyka61bWPHM6q7SgQO0Rpg36AoxLmTeFR+SK1MGbphmWY038MSavwVJVCnBobTg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lyci8yrQdayU+mJruWEq/9znp7KR2gis8tRyYCUiQBY=;
 b=SdruKkTy2vBmyZB+pR0fSMzlufedplNo6y20hkSjeFWT3GdOKQhXvMcSB0CdM65qjFxmDzOSXXQ2WtB7upUog716mRFM8m3seFK1OfkTmuMOHftdsWGhG2eWsJ32EFu2nel7t3l/Sa9/6Nvoz2pIPOGa0jB0c09DZqt+7/tx7ZA=
Received: from DB9PR01CA0015.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::20) by GVXPR08MB426399.eurprd08.prod.outlook.com
 (2603:10a6:150:392::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:07:35 +0000
Received: from DB1PEPF000509F6.eurprd02.prod.outlook.com
 (2603:10a6:10:1d8:cafe::a8) by DB9PR01CA0015.outlook.office365.com
 (2603:10a6:10:1d8::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:07:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F6.mail.protection.outlook.com (10.167.242.152) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ER8XGg5EnaPacoPegIdIEN3poX/7nVXtANL1u5RPOJK7gl651QBmL+alZ557SHQfKarVIi1SdWyZ2X7KkiSBUj6XzmVO/pCA4if1DmxVBhFPsWolVMYU0j0nHCnRUAaB07YFzMneyW4YGW81NojKWazA4hcl+b/IADC5XggZM3pef/+FIngAndl+TsslILsfHVjOFryrftTsJ+OI0ppasKcI/Ucn4+1X8lTRCkOpqRFa4f0zARFZpG7FhyqVqAbLaYs3GR+kFpyJfIhwCOp2dxJ7gfjQEOoznrx9EBUpkurcoQUacJUQL5ZH4qMuxiu/PaXmANJrmMqVFDjhn7p8XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lyci8yrQdayU+mJruWEq/9znp7KR2gis8tRyYCUiQBY=;
 b=VCURp1o440s58WdvLYWFyLaGTSTHjiSprgc3m/nZiH2uTJs9h9Fsk/JM/fDKzGl2oCMEMPC7yrQfMdmaI3LB3NYpb2KBHNRugPfsdBANuHil0Ge/u5EkDTtp4EIDw9OBBt9OkV0HKzdXTHU3R82+Y/h3YIsRZSC76cfsS6Ze5UvguhLOpSQpWh/fL+YpejwsN40Az/ojUSpq2bRvxhSVglIgglELnUKYYMTx2kICdIdJEWNEK1BB2qYgGxDdUt5IT/Mk8Psz+lLq07fD+V8vzQnz7GjlAu7+9DnHPmESALKjxLXL9eP1y/U/yIAvDMlkxGSHjl+D4dER4FCWRi0ajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lyci8yrQdayU+mJruWEq/9znp7KR2gis8tRyYCUiQBY=;
 b=SdruKkTy2vBmyZB+pR0fSMzlufedplNo6y20hkSjeFWT3GdOKQhXvMcSB0CdM65qjFxmDzOSXXQ2WtB7upUog716mRFM8m3seFK1OfkTmuMOHftdsWGhG2eWsJ32EFu2nel7t3l/Sa9/6Nvoz2pIPOGa0jB0c09DZqt+7/tx7ZA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by PAVPR08MB9859.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:01 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:01 +0000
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
Subject: [PATCH v1 01/13] drm/panthor: Add support for AM_DISCOVER registers
Date: Fri, 11 Dec 2026 16:06:23 +0000
Message-ID: <20261211160642.652431-2-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0048.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34a::20) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|PAVPR08MB9859:EE_|DB1PEPF000509F6:EE_|GVXPR08MB426399:EE_
client-request-id: 97a29809-7463-41bf-98bd-2018bf2e9f69
request-id: dc4ad76d-f442-4d94-2a92-08df57a0caa3
X-MS-Office365-Filtering-Correlation-Id: 3737f4e2-8b3d-43b1-8448-08df57a0deab
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261022113327099003|10067099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|56012099006|261021121427099003|261022105027099003|11063799006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: 1+tTIq+kjlV1eyusNafSR6D6Lz6o3zCXjTPOJ2Tk5mLc5vSgLQRT8RhC+urqjSkSm1H3kltgVJ/HQUzy1PWqWGR5maJWLkNyVk/Ge8klHFe/x1VdO0mQ7aMR73DohTVdidWJt7jPiwebBQsBqtHlWgX7gq3DCqMCEPQdEpER4kZLmYFv+wX4O90iIffh4jdfnFIyTzfDcOZHl2FcPKQ1Tfc2uQaEOWg5OGCh94MS5QH0Pc17UoDVqyphFriDK19dIk7MgnOxhTaByM0cjqRcFg0STQbSy0wawPAfdMXZXJBOrv33E3oRyOTSbkJiTXyluZ9XaboM7nAx3MEVtVOB9aIFZpXrxeTKuLxxgQSmBSGrNgdV9Q7lzLrUogJOd5fG56Psi6Z+D+AeZDbpGOww9VeR1NQs0vG13yjtErcEppBk/SsCEM4N3cyGytDQoOvkmlPfx2UnE371MuoxzjMhnU/Fi9nTGSa4YfGc0QvbKnS21uWL/zBSCWK12VZAmn2cJhCrkqMZO4Z9NvUs0BnaVtZrM8qv4iAWAT6ecYU8436PCnRfd9gDibUEuVhPTSmAMYJj+0m49FQWJNhXppa4nb+K45UJRF44Lg1niCROlpAtiFPpwIMziW0bh2yFt8Oz/fxmAJl4M7waSFjKHTvuMbSY0jZrmouFdHy4W7RSVRU=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022113327099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(56012099006)(261021121427099003)(261022105027099003)(11063799006)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Q2LB03EOA2ySwRNJ2rm4SGrBR7hGqb6ZnfyUIZaqV6YisDOLx1cgiljLj/+tC7XxaRAyaNFRwHJSJcxdFgYmatHAdn0zOCBs5aCUgVllGZNriHgQhYRtSZM2n5+t+VGmpGgWk6mYL9QzOFYwZAIeyEdgZ/Ul4NAGTEwtZG9cpaw/5k0pmxrTragehTl0iNchV7qUiOGsUpEikmF9/4dgKPOrlapPwMNXyqxJiqhCNGLTjNmiTV3ZyhFKCbZGJY1YAA4iBYUlNB8NQB4L7qLpikBTA7hVrcE5ofQgZCnGXlN985hMIRzk+LmTg2fTXs0dZEcvhTpbzIlF0NjWH2fgbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9859
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509F6.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: dc4ad76d-f442-4d94-2a92-08df57a0caa3
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|376014|36860700016|23010399003|82310400026|35042699022|1800799024|260925022911599003|260925021911599003|261022113327099003|260925021311599003|261022075727099003|56012099006|261021121427099003|261026121527099003|261009223027099003|10067099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|22082099003|6133799003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: WpvTISaq+ncLbj/meGw90+Xdf7FGynY4cia8Zyp/TvE64UP7ILXoYZfWEuluIUcmvpYYpgQnbYJzg5iLi/vjAHjv/PbEs/QLD/kS9cXp0Pn3/gKYbX00hoaYVDNHFDH13Jw3juPKk2FmvI/Qk9R9f0LffiitsAvj7kGrkgIXwSyTcS4BKrb9yC9zSTnH8paP1pOIDRPxAx3F5jOZRd2w4JRt4nTdpbpQMHDxprkdgxwwFbnSCg2B4SIpw61/nmqwfP/aQ0ZyyvKGhTCfg+/hi+H6YdE6JvaJD7MANTj7spubclzk2oB4D49D/KjT5hy8SHcGDTT+aSLFAnLDzF7m8VXNjtGBpFDJEIAFzxZG0ru6QnC5Iy31BDszF8Zo/POnI6SAqV9JMt20qWmrb8dYriaXYbeCm528lK9dIfM9FbGNIh0sWdns94/B6cffGWHdF9p2Fv3KPnpn/m9fyKCLY1DjIN5nVBVoD+TwYFJwJ0jhih2QtONa2SG1Xgs2fJ9eZpmAmjG7K0yPdhJFiUYLxo1ROHgud2vuqOsg+EwA/K4tmR/Y5c3V8XQ1KSkdBih0DsE75kp5Mr487b9aKrFhVWMrR/XxCX/Eo8r0UQRm4NES78uWw3mne8QBCJcPM5YjhZ05YPQdruMLQeOvTL+LLBH7BgTxmKJPepHGmHNRt4faUV/+3SzjFzhM1oZESqDwBfJpPAPEZzhAVvdgTeQytQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(376014)(36860700016)(23010399003)(82310400026)(35042699022)(1800799024)(260925022911599003)(260925021911599003)(261022113327099003)(260925021311599003)(261022075727099003)(56012099006)(261021121427099003)(261026121527099003)(261009223027099003)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(22082099003)(6133799003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6H4cGckc1app1tu5Owu5HcTqkK4StlIQa2uVDJc7aVP00bIOanwFxzAtEFf0jAX8yD4YkpokBtz9sarAj4oVCm3sIG7+pfMzLfTgGRC3U9mWMMM4glmFCFKc2DWNGdm3ZCmI/jeTdbb8n2Wo4gtiQQFplHWZSzfZK73KWGok1J0JOw6XjjwnhZpGeIAmFGaCSW7rfRU82sk7KCteHrLOF2UjNfgaSrDiZbiqhaGZgIIt5h2I1nTY3Aaa/vnU2pN/58PD0b1WbPbQcrfzFPJsZ4qrfeKb5xc4Z62WikNlEVoAWspxVjPhbXOEhCXmPyjdXALy2Eh+Z/L4+Ye2WESKt136JZKAlU6p/s0jZhM3JK6IDHv1zlM4BXIUsBUp6GuC7zzyaY7R3RmCITcLmpwlVt3a4Aot0ewoqim5l/ANHyd4M68UR6W+IgRQqfwSlHhN
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:35.0987 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3737f4e2-8b3d-43b1-8448-08df57a0deab
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB426399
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

They provide information about the GPU's capabilities to the arbitration
driver.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../arbitration/panthor_partition_control.c   | 12 +++
 .../arbitration/panthor_resource_group.c      | 13 +++
 drivers/gpu/drm/panthor/panthor_am_discover.h | 86 +++++++++++++++++++
 .../drm/panthor/system/panthor_system_drv.c   | 10 +++
 4 files changed, 121 insertions(+)
 create mode 100644 drivers/gpu/drm/panthor/panthor_am_discover.h

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
index 2c0f8dc0b3bf..104c75113fc4 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -8,6 +8,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
 
+#include "panthor_am_discover.h"
 #include "panthor_arbitration.h"
 #include "panthor_device_io.h"
 #include "panthor_partition_control.h"
@@ -67,6 +68,9 @@ struct panthor_partition_control {
 	/** @iomem: CPU mapping of the partition control IOMEM region */
 	void __iomem *iomem;
 
+	/** @am_info: AM_DISCOVER info */
+	struct panthor_am_info am_info;
+
 	/** @irq: IRQ number */
 	int irq;
 
@@ -458,6 +462,14 @@ static int partition_control_init(struct panthor_arbitration *adev, int i)
 	pc->irq_suspended = true;
 	gpu_write(pc->iomem, AM_PART_IRQ_MASK, 0);
 
+	ret = panthor_am_info_init(&pc->am_info, pc->iomem);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read AM_DISCOVER");
+
+	/* If hardware does not support this many PCs return -ENODEV */
+	if (i >= panthor_am_partition_count(&pc->am_info))
+		return -ENODEV;
+
 	spin_lock_init(&pc->lock);
 	pc->current_aw = AW_UNASSIGNED;
 
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index 26b22461f6d3..a9d556fce007 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -8,6 +8,7 @@
 #include <linux/property.h>
 #include <linux/workqueue.h>
 
+#include "panthor_am_discover.h"
 #include "panthor_am_msg.h"
 #include "panthor_arbitration.h"
 #include "panthor_device_io.h"
@@ -38,6 +39,9 @@ struct panthor_resource_group {
 	/** @iomem: CPU mapping of the partition control IOMEM region */
 	void __iomem *iomem;
 
+	/** @am_info: AM_DISCOVER info */
+	struct panthor_am_info am_info;
+
 	/** @irq: IRQ number */
 	int irq;
 
@@ -322,7 +326,16 @@ static int resource_group_init(struct panthor_arbitration *adev, int i)
 	spin_lock_init(&rg->irq_lock);
 	rg->irq_suspended = true;
 
+	ret = panthor_am_info_init(&rg->am_info, rg->iomem);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read AM_DISCOVER");
+
+	/* If hardware does not support this many RGs return -ENODEV */
+	if (i >= panthor_am_resource_group_count(&rg->am_info))
+		return -ENODEV;
+
 	rg->wq = devm_alloc_ordered_workqueue(dev, "panthor-%s-wq", WQ_FREEZABLE, name);
+
 	if (!rg->wq)
 		return -ENOMEM;
 
diff --git a/drivers/gpu/drm/panthor/panthor_am_discover.h b/drivers/gpu/drm/panthor/panthor_am_discover.h
new file mode 100644
index 000000000000..e60a6db5ae73
--- /dev/null
+++ b/drivers/gpu/drm/panthor/panthor_am_discover.h
@@ -0,0 +1,86 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_AM_DISCOVER_H__
+#define __PANTHOR_AM_DISCOVER_H__
+
+#include <linux/types.h>
+#include <linux/bitfield.h>
+
+#include "panthor_device_io.h"
+
+#define AM_ID					0x0
+#define AM_UNIT_FEATURES			0x8
+#define   AM_UNIT_FEATURES_PARTITIONS(x)	FIELD_GET(GENMASK(7, 0), x)
+#define   AM_UNIT_FEATURES_ACCESS_WINDOWS(x)	FIELD_GET(GENMASK(15, 8), x)
+#define   AM_UNIT_FEATURES_SLICES(x)		FIELD_GET(GENMASK(23, 16), x)
+#define   AM_UNIT_FEATURES_RESOURCE_GROUPS(x)	FIELD_GET(GENMASK(31, 24), x)
+#define   AM_UNIT_FEATURES_HAS_PARTITIONING	BIT_U64(32)
+#define AM_SLICE_FEATURES			0x10
+#define   CORE_MASK_STRIDE_GET(x)		FIELD_GET(GENMASK(7, 0), x)
+#define AM_SLICE_CORES				0x18
+#define   AM_SLICE_CORES_GET(x, n)		(((u64)(x) >> ((n) * 8)) & 0xFF)
+
+#define AM_MAX_RG_COUNT				4
+#define AM_MAX_SLICE_COUNT			8
+#define AM_MAX_PC_COUNT				4
+#define AM_MAX_AW_COUNT				16
+
+struct panthor_am_info {
+	u64 am_id;
+	u64 am_unit_features;
+	u64 am_slice_features;
+};
+
+static inline bool panthor_am_has_partitioning(struct panthor_am_info *info)
+{
+	return info->am_unit_features & AM_UNIT_FEATURES_HAS_PARTITIONING;
+}
+
+static inline u8 panthor_am_partition_count(struct panthor_am_info *info)
+{
+	return AM_UNIT_FEATURES_PARTITIONS(info->am_unit_features);
+}
+
+static inline u8 panthor_am_aw_count(struct panthor_am_info *info)
+{
+	return AM_UNIT_FEATURES_ACCESS_WINDOWS(info->am_unit_features);
+}
+
+static inline u8 panthor_am_slice_count(struct panthor_am_info *info)
+{
+	return AM_UNIT_FEATURES_SLICES(info->am_unit_features);
+}
+
+static inline u8 panthor_am_resource_group_count(struct panthor_am_info *info)
+{
+	return AM_UNIT_FEATURES_RESOURCE_GROUPS(info->am_unit_features);
+}
+
+static inline int panthor_am_info_init(struct panthor_am_info *info,
+				       void __iomem *iomem)
+{
+	info->am_id = gpu_read64(iomem, AM_ID);
+	if (!info->am_id)
+		return -ENXIO;
+
+	info->am_unit_features = gpu_read64(iomem, AM_UNIT_FEATURES);
+
+	if (panthor_am_has_partitioning(info))
+		info->am_slice_features = gpu_read64(iomem, AM_SLICE_FEATURES);
+
+	if (!panthor_am_resource_group_count(info) ||
+	    !panthor_am_slice_count(info) ||
+	    !panthor_am_partition_count(info) || !panthor_am_aw_count(info))
+		return -EOPNOTSUPP;
+
+	if (panthor_am_resource_group_count(info) > AM_MAX_RG_COUNT ||
+	    panthor_am_slice_count(info) > AM_MAX_SLICE_COUNT ||
+	    panthor_am_partition_count(info) > AM_MAX_PC_COUNT ||
+	    panthor_am_aw_count(info) > AM_MAX_AW_COUNT)
+		return -ERANGE;
+
+	return 0;
+}
+
+#endif
diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
index 5810a4e09147..ee1971178734 100644
--- a/drivers/gpu/drm/panthor/system/panthor_system_drv.c
+++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
@@ -12,6 +12,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/types.h>
 
+#include "panthor_am_discover.h"
 #include "panthor_device_io.h"
 
 #define AM_SYS_IRQ_RAWSTAT			0x40
@@ -50,6 +51,9 @@ struct panthor_system {
 	/** @iomem: CPU mapping of the AM_SYSTEM IOMEM region */
 	void __iomem *iomem;
 
+	/** @am_info: AM_DISCOVER info */
+	struct panthor_am_info am_info;
+
 	/** @regulator: Pointer to device regulator */
 	struct regulator *regulator;
 
@@ -329,6 +333,12 @@ static int panthor_system_probe(struct platform_device *pdev)
 		}
 	}
 
+	ret = panthor_am_info_init(&sdev->am_info, iomem);
+	if (ret) {
+		dev_err(dev, "Failed to read AM_DISCOVER");
+		goto err_rpm_put;
+	}
+
 	ret = panthor_system_reset(sdev);
 	if (ret) {
 		dev_err(dev, "Failed to reset GPU");
-- 
2.43.0

