Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E5E606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=I1PH5LGn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=I1PH5LGn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF39611351A;
	Fri, 11 Dec 2026 16:08:43 +0000 (UTC)
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazon11013044.outbound.protection.outlook.com [40.107.159.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82CB8113501
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:31 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=TmU2J7k2mI7CeeN7JdDu92JQ8kXTQav6n8afTe+vjj+BLB2YoJzqkv9WC5pazreKZsRkN56eHD4MbMq1EoeKiqJnWM0kgJi65S0lYNMCX/EdPzWTv3EdOmTcC96R4hawrvwsU21bfxPOlF3drYEcmWJdWI4cVRKoOkuwzmtKpzx6tte6e54WqWHmxQEVyFa4T7LUELSPVBCJoNiQywegQS4z4HAvUX89nA24nc6SlAkaGz4OiatBNYEEwyEr5Td5bJL05kKy0P2Kfe3QgWXtdmszuVv499GDQEdj+28ahbmOFrWIRQGLo2HKC9J3h8lCoGQuAiNDa99cri1yiuGIeQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DOpv02tLf5sEw/4jRBjBmqHROBXDyGMM5eNwCQkrSRo=;
 b=DcjsqAlQnJASIsntmUbPbu76yXH2HYo36c3ZLoOXyuf2LV7Iw3PZcItXrLHUWf1xYKiwDtSanLFzP7BVn6jiomV1f0BHnSHtx1lYnztTrhH9AaL5z0IGnNzVBDT6qG1i+7A7LBAeDrPhhE5PAwIRybHLFOuAasDrG6ol76O30LAA+HJDdkk4Nagq7X+eRTiNp7DqVgsei0sbsk9bDT4ekau3uW77IYcvEW+qdr1i1u2r3Ym8PFcpTGsb/a/uaLYQNc8x68eqEUEYKB6V91bSrxSLrJE1MNNky0ppfZWU+zk8s1VbHMSqbAotT0XB1DSuD/TE9zezOJuTZrxa05Dlbw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DOpv02tLf5sEw/4jRBjBmqHROBXDyGMM5eNwCQkrSRo=;
 b=I1PH5LGnKzNcFil3EEThhpVfT9t+Rcqnwt3fm/OuRNatThl48MC7KD1voqf1lRydgT/BA86LloBg/914ULVop6X7OL7fu3cN9f3hPSRM1hxeV9tiatSARjommdW9zXv+A56oYYkNAHs+mTXf8jC7S2kb7aBvAjyKS4rxuIX1vd0=
Received: from DUZPR01CA0074.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::20) by GVXPR08MB11845.eurprd08.prod.outlook.com
 (2603:10a6:150:315::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:08:26 +0000
Received: from MAD0EPF000008B6.eurprd04.prod.outlook.com
 (2603:10a6:10:3c2:cafe::91) by DUZPR01CA0074.outlook.office365.com
 (2603:10a6:10:3c2::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B6.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N36GURNZg5RYJSmJ5kvqI3NSuBFLXhCsJonmd56nUffcbJAksOdNuzOYF/5H5vL8fBU2r35jMpuhDgmPwxtusGgDmzHFixb/zYURbpavd4S3nkLkV6ycYeHitfIboWDVW0SJ6fTO91OmcZ401INa4pwMmqDRT91mQGNpLxoRl23fnU9oeY0ZDD0H5LsKxD2RzwaFSE1ZW3Hvy0Z2PeSPT6+99lG/xiPG3x0Zrmp0udefVJU5LcCUV7qiVTNvQEQV0cs3dDLdMs1XI9/MDr1rfp+0rN7v8iBrnG0mRRE2VtK5QzUzWRsc84W1tpWyhdr+rLKdGAHnnr38e6w38dcJ5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DOpv02tLf5sEw/4jRBjBmqHROBXDyGMM5eNwCQkrSRo=;
 b=waq25tTeMVcoO61ym4FvADZgMXbezWTfTbcnkt3HSA3dv5Ix91eiiSoelY7dt14rvYFc2brocxBwjx3KWe1dpuQqLqWj+0jIG4xme4rvIIVJqgW/StYBcqCF15h+ZFTplP5AB7y8BJW/ho3XfBjxRuL8FKfmMlSqWSY+W8CQ2QhlDvmd6D170v3CSCLwD2z0fPMwN/MZNvLt3+frLbnZTVvsuRanCQQOAsXKdvYjKg/5NJ2E72NVHe0FWB0oyjBMpGVEyb1yh1BoFkVPnCvLmYOGhTDlNk9t6iOzvzQDUmpPphsVq/bqwoJtZGo11DgxTzaQBwEJNzS5EBMNCVw4MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DOpv02tLf5sEw/4jRBjBmqHROBXDyGMM5eNwCQkrSRo=;
 b=I1PH5LGnKzNcFil3EEThhpVfT9t+Rcqnwt3fm/OuRNatThl48MC7KD1voqf1lRydgT/BA86LloBg/914ULVop6X7OL7fu3cN9f3hPSRM1hxeV9tiatSARjommdW9zXv+A56oYYkNAHs+mTXf8jC7S2kb7aBvAjyKS4rxuIX1vd0=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by DU2PR08MB10203.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:44 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:44 +0000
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
Subject: [PATCH v1 12/13] drm/panthor: Add arbitration sysfs interface
Date: Fri, 11 Dec 2026 16:06:34 +0000
Message-ID: <20261211160642.652431-13-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0300.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:370::12) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|DU2PR08MB10203:EE_|MAD0EPF000008B6:EE_|GVXPR08MB11845:EE_
client-request-id: a716c644-ceb8-4c91-aa79-a15acf0a7ec2
request-id: 46dda573-2d3d-4ddd-59a5-08df57a0e3f5
X-MS-Office365-Filtering-Correlation-Id: 2bb34a81-0554-440c-cbc4-08df57a0fcbd
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|5023799004|6133799003|11063799006|261009221227099003|261009223027099003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|10067099003|261102123227099003|261022113327099003;
X-Microsoft-Antispam-Message-Info-Original: +bZ7CUnp5pxAAIBpKUT+tWX8Kc+TGw8GS8H6TijLqdmArJGKSxDetFtdfsfN8eJjvi15IKi7SzF4W12NtBjWNvl9Uu1kWqYQoCk29UhVbibJHCdMjzdesGFhzT6f+iuDEBao3fv3zz9OshcBm7W/J60DOUuU7YdLiC2qLgqspvz/OnfPb1rP7k4FRKDDGxP3S7p6nbs/CsMeGTkwMY9ma9SaJ4t5YgW2lQsU5Rb/pID3Si4xoSI3pP8uRL6NI4BPj3SnghHtFBIUKJNNahcQWHsBGIYQ34jsOxhRkcNd398ceR9t9GTP+dwGrwhOM122LalTxy9dkjKBNGiK85Vv7cvuE/ucMm8n9UU5Gi1XvCTpT55Veti388eT4i4kyK2qstxse2ZpfwnN/h0y3t/q+fSuG3WOP50fF97xLdn0jTQHo/w8T0Eaxb9N5M04RBNuv/d8i1oViy4xsgS8MGD2gFkexwDbLzZls1/fR1uYIk7ulhJ2r3b1ch6ohcSv9dU1FSa5tWwFVGRo7HeIOOmHip0B19bhxQEq5QPUIEIa17lmFSucLAEvsdFsXzpWDsZ0yoVXDbBTj4zL3Zk4PBObFxygdv1MCvx3qtFOuQ3MXWGqhiyQMGi1UWPn0Fn0TtENcS6r0waGuWbS1paXbqLk6c4CMedNojUoAx7vok8ESms=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(5023799004)(6133799003)(11063799006)(261009221227099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(10067099003)(261102123227099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: O+PasL2z5BQSC8dO6bD9yRWw33iK09U/DSqVM0pMXDsJ8NhgkALWGR1TaMVRrulcV5DTettKLH5fjtx1K+EIvbcldugDzIVCuPLztU7IUOM//OPVqE1lQ7IzRIbRbYXw4rTcnjlqBjYkoFY8imViK258NfiZmMAJdZupmhbM5Np38QzikEccqXkkMtVE0HG/RJhFVvqvKnWjFVX3ZXaZPsl46iN8E0/HIezs4QddMa3qARx1Wx0worGh0/9M3dfTYdubyuXP3T1VcbXZNapYr+4/gj1j74tI3ga9EeTmHDHPeXfmUcGQoW3OmAQxGDo/4FCOJABPbD4tfNigxKnqeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10203
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 46dda573-2d3d-4ddd-59a5-08df57a0e3f5
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|376014|36860700016|1800799024|35042699022|82310400026|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261022113327099003|261021123027099003|261021121427099003|261009221227099003|5023799004|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: IiR8YkUNn7Z2vhK+bsnEqsfAaR0Uc+Aj/m6uggQoXwU1plx3JCZclotTNqgegQEwMgeFPc3Co6M7GU1FTDoW1VUUJkRw8t0IiiXKTkt4l6T+aSCLiNW6NWMY6QYaotSQB2CXGRmm5M7CefM1FIHwdmIUQEJQA8TuDbNoRRWEgxX/N68e5OWSbrjYgpzYTzwcXuTBWun4Ly5pK15LsKwYgH2kZkSVo+Qi5yQWfSRaxI7zUCO/LFehws9oFnMFtfCjU3e+oXP0mOcwSKevivPg3Jl5HOWLzBVBHVjPJbl/mQab7O03GWHIOA8RdtEbDsWzoMF9NgRECF4TRfikkHULRBKIqczOpFuefqpuByTx59k2rqFtOwNi+6bWvg8xJZZdX4JS7OzA6xAToxNz0I8f+SmN+QHwLBLfPcdlC248J+l0ke8+CpVhZ1vzR6PaYl/E+4zL9VyffX2c8537/VlX+s+hIRy7tF7HVakUXnT0/osY9mTvMxLL/QXTEgYHTy9wjqCJ7E3fEjns0ULZEEukLs/nWTIwoujHwmvVrUz0gwtQrO62SQDyZ1BICvvH+X89olZqC3vBRz0iNGwpbMCBZRBoRxjdfKe3rFoz2c8/u5SGeES1UZB+qsWqAG15dp9jNtMUYzQL68+aJZ7t/76UosYEQifM4wT0/8oVNUlKG+pD7ISf+LVitPnZbgkqh6aS6ARBTn3vaFMRH+y/izh9YQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(376014)(36860700016)(1800799024)(35042699022)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261021123027099003)(261021121427099003)(261009221227099003)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3ZvKSXMUSm63Xn4I6+66jN74sFmblvYske4UPjWuU9U41aOd4zvCoj+DiZF1Pvy1y4h6GKHQKPFCGdmlE3Ju1gMIJmP4tLRC7B/D0m11E4FdCjypaSqyZnI0e4ubWqheQtnInmqKdfNPsLqXcbkrpTLpwp7orMFLfuG3clBd8HwGrcdTHM009VgEaecwxEYXut2bCx4f1RckQkjXE9eZw0fScteNExZGd7qQmBmTjhm+HfEurQgAm9giT95Xs+b2aceVhGTCaCy9nlzA3j0GVZ7E06jAZmWqNRuvWaBHFdB3bIchieIG/ghR5kznOVr92PpYWuEiT2/gB7lEZf360+U2BUn3jfZycvrjufvS8q0k3QsMZ52+45wtLXGxb2E16tBX3OHD2MPr3or8jKHEdUt7gPlH6RUxakwR8jOe3p4nJThpSAdWhpnAueBTVvrX
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:25.4694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb34a81-0554-440c-cbc4-08df57a0fcbd
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11845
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

Add per-resource-group arbiter directories reporting partition,
access-window and slice masks, per-partition access-window and slice
assignment controls, and per-slice shader/NX counts. Document the new
ABI and the module parameters used by the arbitration scheduler.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../testing/sysfs-driver-panthor-arbitration  |  64 ++-
 drivers/gpu/drm/panthor/arbitration/Makefile  |   1 +
 .../panthor/arbitration/panthor_arbitration.h |   4 +
 .../arbitration/panthor_arbitration_drv.c     |   7 +
 .../arbitration/panthor_arbitration_sysfs.c   | 536 ++++++++++++++++++
 .../arbitration/panthor_arbitration_sysfs.h   |  13 +
 .../arbitration/panthor_resource_group.c      |  27 +
 .../arbitration/panthor_resource_group.h      |   4 +
 8 files changed, 654 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.h

diff --git a/Documentation/ABI/testing/sysfs-driver-panthor-arbitration b/Documentation/ABI/testing/sysfs-driver-panthor-arbitration
index fbd21270a241..068a1f2db6bc 100644
--- a/Documentation/ABI/testing/sysfs-driver-panthor-arbitration
+++ b/Documentation/ABI/testing/sysfs-driver-panthor-arbitration
@@ -1,6 +1,67 @@
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/partitions_mask
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Reports the partition mask exposed by this resource group.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/access_windows_mask
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Reports the access window mask exposed by this resource group.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/slices_mask
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Reports the slice mask exposed by this resource group.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/slices/slice.[0-7]/shader_count
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Reports the number of shader cores available in this slice.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/slices/slice.[0-7]/nx_count
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Reports the number of Neural Accelerators (NXs) available in this slice.
+		The value is provided by the nx_per_slice module parameter.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/partitions/partition.[0-3]/assigned_slices
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Configures the assigned slices for this partition.
+		The value is a slice mask.
+		Writes can fail if the mask contains slices outside this
+		resource group, if the mask is sparse, if any requested slice
+		is assigned to another partition, or if the re-partitioning
+		operation is not available or fails. Partition creation failure
+		would mean the partition would remain deallocated.
+
+What:		/sys/bus/platform/devices/*.gpu-arbitration/arbiter.[0-3]/partitions/partition.[0-3]/assigned_access_windows
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Configures the enabled access windows (AW) for this partition.
+		AWs that are not enabled will fail to probe with -ETIMEDOUT.
+
+What:		/sys/module/panthor_arbitration/parameters/nx_per_slice
+Date:		July 2026
+Contact:	Arm Ltd.
+Description:
+		Configures the number of Neural Accelerators (NXs) per slice for
+		automotive multipartition GPUs.
+		The value is encoded as a 64-bit integer where byte x contains
+		the NX count for slice x.
+		For example, 0x0000000001010101 means one NX on slices 0..3.
+
+		Default: 0x0
+
 What:		/sys/module/panthor_arbitration/parameters/request_timeout
 Date:		September 2026
-KernelVersion:	7.2.0
 Contact:	Arm Ltd.
 Description:
 		Controls how long, in milliseconds, the arbitration scheduler
@@ -9,7 +70,6 @@ Description:
 
 What:		/sys/module/panthor_arbitration/parameters/yield_timeout
 Date:		September 2026
-KernelVersion:	7.2.0
 Contact:	Arm Ltd.
 Description:
 		Controls how long, in milliseconds, the arbitration scheduler
diff --git a/drivers/gpu/drm/panthor/arbitration/Makefile b/drivers/gpu/drm/panthor/arbitration/Makefile
index 22ed68948fee..784d4980aa8c 100644
--- a/drivers/gpu/drm/panthor/arbitration/Makefile
+++ b/drivers/gpu/drm/panthor/arbitration/Makefile
@@ -5,6 +5,7 @@ obj-$(CONFIG_DRM_PANTHOR_ARBITRATION) += panthor_arbitration.o
 panthor_arbitration-y := \
 	panthor_arbitration_drv.o \
 	panthor_arbitration_sched.o \
+	panthor_arbitration_sysfs.o \
 	panthor_partition_control.o \
 	panthor_resource_group.o
 
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index f45b51d8b56e..30284caf5190 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -13,6 +13,7 @@
 
 struct device;
 struct panthor_arbitration_sched;
+struct panthor_arbitration_sysfs;
 struct panthor_partition_control;
 struct panthor_resource_group;
 
@@ -46,6 +47,9 @@ struct panthor_arbitration {
 	/** @sched: Pointer to scheduler data. 1 sched per partition */
 	struct panthor_arbitration_sched *sched[AM_ARB_MAX_PC_COUNT];
 
+	/** @sysfs: Pointer to sysfs data. 1 sysfs per resource group */
+	struct panthor_arbitration_sysfs *sysfs[AM_ARB_MAX_RG_COUNT];
+
 	/** @dt_info: Properties parsed from the device tree */
 	struct panthor_arbitration_dt_info dt_info;
 
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index fa3e5955d1ef..f1d02a540bef 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -15,6 +15,7 @@
 #include "panthor_am_discover.h"
 #include "panthor_arbitration.h"
 #include "panthor_arbitration_sched.h"
+#include "panthor_arbitration_sysfs.h"
 #include "panthor_partition_control.h"
 #include "panthor_resource_group.h"
 
@@ -824,6 +825,10 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_term;
 
+	ret = panthor_arbitration_sysfs_init(adev);
+	if (ret)
+		goto err_term;
+
 	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 	if (ret)
 		goto err_depopulate;
@@ -837,6 +842,7 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 
 err_depopulate:
 	of_platform_depopulate(dev);
+	panthor_arbitration_sysfs_term(adev);
 
 err_term:
 	panthor_arbitration_sched_term(adev);
@@ -865,6 +871,7 @@ static void panthor_arbitration_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(adev->dev);
 
+	panthor_arbitration_sysfs_term(adev);
 	panthor_arbitration_sched_term(adev);
 	panthor_partition_control_term(adev);
 	panthor_resource_group_term(adev);
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
new file mode 100644
index 000000000000..f03ed8ae2d89
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
@@ -0,0 +1,536 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/device.h>
+#include <linux/kobject.h>
+#include <linux/pm_runtime.h>
+#include <linux/sysfs.h>
+
+#include "panthor_am_discover.h"
+#include "panthor_arbitration.h"
+#include "panthor_arbitration_sysfs.h"
+#include "panthor_partition_control.h"
+#include "panthor_resource_group.h"
+
+struct panthor_arb_sysfs_slice {
+	struct kobject kobj;
+	struct device *dev;
+	struct panthor_resource_group *rg;
+	u8 id;
+};
+
+struct panthor_arb_sysfs_partition {
+	struct kobject kobj;
+	struct device *dev;
+	u8 id;
+};
+
+struct panthor_arbitration_sysfs {
+	struct kobject kobj;
+	struct device *dev;
+	struct panthor_resource_group *rg;
+
+	struct kobject *partitions_kobj;
+	struct kobject *slices_kobj;
+
+	struct panthor_arb_sysfs_partition *partitions[AM_ARB_MAX_PC_COUNT];
+	struct panthor_arb_sysfs_slice *slices[AM_ARB_MAX_SLICE_COUNT];
+};
+
+/* Slices sysfs */
+
+static ssize_t shader_count_show(struct kobject *kobj,
+				 struct kobj_attribute *attr, char *buf)
+{
+	struct panthor_arb_sysfs_slice *slice;
+	u64 mask;
+	u8 count;
+	int ret;
+
+	slice = container_of(kobj, struct panthor_arb_sysfs_slice, kobj);
+
+	ret = panthor_resource_group_get_slice_sc_count_mask(slice->rg, &mask);
+	if (ret)
+		return ret;
+
+	count = AM_SLICE_CORES_GET(mask, slice->id);
+
+	return sysfs_emit(buf, "%u\n", count);
+}
+
+static ssize_t nx_count_show(struct kobject *kobj, struct kobj_attribute *attr,
+			     char *buf)
+{
+	struct panthor_arb_sysfs_slice *slice;
+	u64 mask;
+	u8 count;
+	int ret;
+
+	slice = container_of(kobj, struct panthor_arb_sysfs_slice, kobj);
+
+	ret = panthor_resource_group_get_slice_nx_count_mask(slice->rg, &mask);
+	if (ret)
+		return ret;
+
+	count = AM_SLICE_CORES_GET(mask, slice->id);
+
+	return sysfs_emit(buf, "%u\n", count);
+}
+
+static struct kobj_attribute shader_count_attr = __ATTR_RO(shader_count);
+static struct kobj_attribute nx_count_attr = __ATTR_RO(nx_count);
+
+static struct attribute *slice_attrs[] = {
+	&shader_count_attr.attr,
+	&nx_count_attr.attr,
+	NULL, /* sentinel */
+};
+
+static const struct attribute_group slice_attr_group = {
+	.attrs = slice_attrs,
+};
+
+static void arbitration_sysfs_slice_release(struct kobject *kobj)
+{
+	struct panthor_arb_sysfs_slice *slice;
+
+	slice = container_of(kobj, struct panthor_arb_sysfs_slice, kobj);
+
+	kfree(slice);
+}
+
+static const struct kobj_type slice_sysfs_ktype = {
+	.release = arbitration_sysfs_slice_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+};
+
+static void
+arbitration_sysfs_slices_term(struct panthor_arbitration_sysfs *asys)
+{
+	for (int i = 0; i < AM_ARB_MAX_SLICE_COUNT; i++) {
+		struct panthor_arb_sysfs_slice *slice = asys->slices[i];
+
+		if (!slice)
+			continue;
+
+		asys->slices[i] = NULL;
+		kobject_del(&slice->kobj);
+		kobject_put(&slice->kobj);
+	}
+
+	kobject_del(asys->slices_kobj);
+	kobject_put(asys->slices_kobj);
+	asys->slices_kobj = NULL;
+}
+
+static int arbitration_sysfs_slices_init(struct panthor_arbitration_sysfs *asys)
+{
+	struct panthor_am_info *am_info;
+	unsigned long rg_slice_mask;
+	u8 slice_id;
+	int ret;
+
+	am_info = panthor_resource_group_get_am_info(asys->rg);
+
+	/* Non-partitioning capable GPUs do not have slice information */
+	if (!panthor_am_has_partitioning(am_info))
+		return 0;
+
+	/* Init "slices" container */
+	asys->slices_kobj = kobject_create_and_add("slices", &asys->kobj);
+	if (!asys->slices_kobj)
+		return -ENOMEM;
+
+	rg_slice_mask = panthor_resource_group_get_am_slice_mask(asys->rg);
+	for_each_set_bit(slice_id, &rg_slice_mask, AM_ARB_MAX_SLICE_COUNT) {
+		struct panthor_arb_sysfs_slice *slice;
+
+		slice = kzalloc_obj(*slice);
+		if (!slice) {
+			ret = -ENOMEM;
+			goto err_unwind;
+		}
+
+		slice->dev = asys->dev;
+		slice->id = slice_id;
+		slice->rg = asys->rg;
+
+		ret = kobject_init_and_add(&slice->kobj, &slice_sysfs_ktype,
+					   asys->slices_kobj, "slice.%u",
+					   slice_id);
+		if (ret) {
+			kobject_put(&slice->kobj);
+			goto err_unwind;
+		}
+		asys->slices[slice_id] = slice;
+
+		ret = sysfs_create_group(&slice->kobj, &slice_attr_group);
+		if (ret)
+			goto err_unwind;
+	}
+
+	return 0;
+
+err_unwind:
+	arbitration_sysfs_slices_term(asys);
+
+	return ret;
+}
+
+/* Partition sysfs */
+
+static ssize_t assigned_access_windows_show(struct kobject *kobj,
+					    struct kobj_attribute *attr,
+					    char *buf)
+{
+	struct panthor_arb_sysfs_partition *partition;
+	struct panthor_arbitration *adev;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+	adev = dev_get_drvdata(partition->dev);
+	if (!adev)
+		return -ENODEV;
+
+	return sysfs_emit(buf, "0x%x\n",
+			  panthor_arbitration_aw_assign_get(adev,
+							    partition->id));
+}
+
+static ssize_t assigned_access_windows_store(struct kobject *kobj,
+					     struct kobj_attribute *attr,
+					     const char *buf, size_t count)
+{
+	struct panthor_arb_sysfs_partition *partition;
+	struct panthor_arbitration *adev;
+	u32 mask;
+	int ret;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+	adev = dev_get_drvdata(partition->dev);
+	if (!adev)
+		return -ENODEV;
+
+	ret = kstrtou32(buf, 0, &mask);
+	if (ret < 0)
+		return ret;
+
+	ret = panthor_arbitration_aw_assign_set(adev, partition->id, mask);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static ssize_t assigned_slices_show(struct kobject *kobj,
+				    struct kobj_attribute *attr, char *buf)
+{
+	struct panthor_arb_sysfs_partition *partition;
+	struct panthor_partition_control *pc;
+	struct panthor_arbitration *adev;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+	adev = dev_get_drvdata(partition->dev);
+	if (!adev)
+		return -ENODEV;
+
+	if (!adev->pc[partition->id]) {
+		dev_warn(adev->dev, "pc[%u] not initialized", partition->id);
+		return -EINVAL;
+	}
+
+	pc = adev->pc[partition->id];
+
+	return sysfs_emit(buf, "0x%x\n",
+			  panthor_partition_control_get_assigned_slices(pc));
+}
+
+static ssize_t assigned_slices_store(struct kobject *kobj,
+				     struct kobj_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct panthor_arb_sysfs_partition *partition;
+	struct panthor_arbitration *adev;
+	u8 mask;
+	int ret;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+	adev = dev_get_drvdata(partition->dev);
+
+	ret = kstrtou8(buf, 0, &mask);
+	if (ret < 0)
+		return ret;
+
+	ret = panthor_arbitration_slice_assign_set(adev, partition->id, mask);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static struct kobj_attribute assigned_aw_attr =
+	__ATTR_RW(assigned_access_windows);
+static struct kobj_attribute assigned_slices_attr = __ATTR_RW(assigned_slices);
+
+static struct attribute *partition_attrs[] = {
+	&assigned_aw_attr.attr,
+	&assigned_slices_attr.attr,
+	NULL, /* sentinel */
+};
+
+static umode_t partition_attr_visible(struct kobject *kobj,
+				      struct attribute *attr, int n)
+{
+	struct panthor_arb_sysfs_partition *partition;
+	struct panthor_resource_group *rg;
+	struct panthor_arbitration *adev;
+	struct panthor_am_info *am_info;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+	adev = dev_get_drvdata(partition->dev);
+
+	rg = adev->rg[adev->pc_rg_map[partition->id]];
+	am_info = panthor_resource_group_get_am_info(rg);
+
+	/*
+	 * Non-partitioning capable GPUs only has a single slice that cannot be
+	 * modified. Set assigned_slices_attr to read only.
+	 */
+	if (attr == &assigned_slices_attr.attr &&
+	    !panthor_am_has_partitioning(am_info))
+		return attr->mode & ~0222;
+
+	return attr->mode;
+}
+
+static const struct attribute_group partition_attr_group = {
+	.attrs = partition_attrs,
+	.is_visible = partition_attr_visible,
+};
+
+static void arbitration_sysfs_partition_release(struct kobject *kobj)
+{
+	struct panthor_arb_sysfs_partition *partition;
+
+	partition =
+		container_of(kobj, struct panthor_arb_sysfs_partition, kobj);
+
+	kfree(partition);
+}
+
+static const struct kobj_type partition_sysfs_ktype = {
+	.release = arbitration_sysfs_partition_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+};
+
+static void
+arbitration_sysfs_partitions_term(struct panthor_arbitration_sysfs *asys)
+{
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		struct panthor_arb_sysfs_partition *partition =
+			asys->partitions[i];
+
+		if (!partition)
+			continue;
+
+		asys->partitions[i] = NULL;
+		kobject_del(&partition->kobj);
+		kobject_put(&partition->kobj);
+	}
+
+	kobject_del(asys->partitions_kobj);
+	kobject_put(asys->partitions_kobj);
+	asys->partitions_kobj = NULL;
+}
+
+static int
+arbitration_sysfs_partitions_init(struct panthor_arbitration_sysfs *asys)
+{
+	unsigned long partition_mask =
+		panthor_resource_group_get_am_partition_mask(asys->rg);
+	struct panthor_arbitration *adev = dev_get_drvdata(asys->dev);
+	u8 pc_id;
+	int ret;
+
+	/* Init "partitions" container */
+	asys->partitions_kobj =
+		kobject_create_and_add("partitions", &asys->kobj);
+	if (!asys->partitions_kobj)
+		return -ENOMEM;
+
+	/* Init assigned partitions */
+	for_each_set_bit(pc_id, &partition_mask, AM_ARB_MAX_PC_COUNT) {
+		struct panthor_arb_sysfs_partition *partition;
+
+		if (!adev->pc[pc_id]) {
+			dev_warn(asys->dev, "pc[%u] not initialized", pc_id);
+			continue;
+		}
+
+		partition = kzalloc_obj(*partition);
+		if (!partition) {
+			ret = -ENOMEM;
+			goto err_unwind;
+		}
+
+		partition->dev = asys->dev;
+		partition->id = pc_id;
+
+		ret = kobject_init_and_add(&partition->kobj,
+					   &partition_sysfs_ktype,
+					   asys->partitions_kobj,
+					   "partition.%u", pc_id);
+		if (ret) {
+			kobject_put(&partition->kobj);
+			goto err_unwind;
+		}
+		asys->partitions[pc_id] = partition;
+
+		ret = sysfs_create_group(&partition->kobj,
+					 &partition_attr_group);
+		if (ret)
+			goto err_unwind;
+	}
+
+	return 0;
+
+err_unwind:
+	arbitration_sysfs_partitions_term(asys);
+
+	return ret;
+}
+
+/* Arbiter sysfs */
+
+static ssize_t slices_mask_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	struct panthor_arbitration_sysfs *asys =
+		container_of(kobj, struct panthor_arbitration_sysfs, kobj);
+
+	return sysfs_emit(buf, "0x%x\n",
+			  panthor_resource_group_get_am_slice_mask(asys->rg));
+}
+
+static ssize_t partitions_mask_show(struct kobject *kobj,
+				    struct kobj_attribute *attr, char *buf)
+{
+	struct panthor_arbitration_sysfs *asys =
+		container_of(kobj, struct panthor_arbitration_sysfs, kobj);
+
+	return sysfs_emit(buf, "0x%x\n",
+		panthor_resource_group_get_am_partition_mask(asys->rg));
+}
+
+static ssize_t access_windows_mask_show(struct kobject *kobj,
+					struct kobj_attribute *attr, char *buf)
+{
+	struct panthor_arbitration_sysfs *asys =
+		container_of(kobj, struct panthor_arbitration_sysfs, kobj);
+
+	return sysfs_emit(buf, "0x%x\n",
+		panthor_resource_group_get_am_aw_mask(asys->rg));
+}
+
+static struct kobj_attribute slices_mask_attr = __ATTR_RO(slices_mask);
+static struct kobj_attribute partitions_mask_attr = __ATTR_RO(partitions_mask);
+static struct kobj_attribute access_windows_mask_attr =
+	__ATTR_RO(access_windows_mask);
+
+static struct attribute *arbiter_attrs[] = {
+	&slices_mask_attr.attr,
+	&partitions_mask_attr.attr,
+	&access_windows_mask_attr.attr,
+	NULL, /* sentinel */
+};
+
+static const struct attribute_group arbiter_attr_group = {
+	.attrs = arbiter_attrs,
+};
+
+static void arbitration_sysfs_arbitration_release(struct kobject *kobj)
+{
+	struct panthor_arbitration_sysfs *asys;
+
+	asys = container_of(kobj, struct panthor_arbitration_sysfs, kobj);
+
+	kfree(asys);
+}
+
+static const struct kobj_type arbiter_sysfs_ktype = {
+	.release = arbitration_sysfs_arbitration_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+};
+
+void panthor_arbitration_sysfs_term(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_arbitration_sysfs *asys = adev->sysfs[i];
+
+		if (!asys)
+			continue;
+
+		arbitration_sysfs_slices_term(asys);
+		arbitration_sysfs_partitions_term(asys);
+
+		adev->sysfs[i] = NULL;
+		kobject_del(&asys->kobj);
+		kobject_put(&asys->kobj);
+	}
+}
+
+int panthor_arbitration_sysfs_init(struct panthor_arbitration *adev)
+{
+	struct device *dev = adev->dev;
+	int i;
+	int ret;
+
+	/* Arbiters are create per resource group instance. */
+	for (i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_resource_group *rg = adev->rg[i];
+		struct panthor_arbitration_sysfs *asys;
+
+		if (!rg)
+			continue;
+
+		asys = kzalloc_obj(*asys);
+		if (!asys) {
+			ret = -ENOMEM;
+			goto err_unwind;
+		}
+
+		asys->dev = dev;
+		asys->rg = rg;
+
+		ret = kobject_init_and_add(&asys->kobj, &arbiter_sysfs_ktype,
+					   &dev->kobj, "arbiter.%d", i);
+		if (ret) {
+			kobject_put(&asys->kobj);
+			goto err_unwind;
+		}
+		adev->sysfs[i] = asys;
+
+		ret = sysfs_create_group(&asys->kobj, &arbiter_attr_group);
+		if (ret)
+			goto err_unwind;
+
+		ret = arbitration_sysfs_partitions_init(asys);
+		if (ret)
+			goto err_unwind;
+
+		ret = arbitration_sysfs_slices_init(asys);
+		if (ret)
+			goto err_unwind;
+	}
+
+	return 0;
+
+err_unwind:
+	panthor_arbitration_sysfs_term(adev);
+
+	return ret;
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.h
new file mode 100644
index 000000000000..d7056d6a362f
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_ARBITRATION_SYSFS_H__
+#define __PANTHOR_ARBITRATION_SYSFS_H__
+
+struct panthor_arbitration;
+
+int panthor_arbitration_sysfs_init(struct panthor_arbitration *adev);
+
+void panthor_arbitration_sysfs_term(struct panthor_arbitration *adev);
+
+#endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index a037f1b523e7..08223fb8b6cc 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -3,6 +3,7 @@
 
 #include <linux/interrupt.h>
 #include <linux/iopoll.h>
+#include <linux/moduleparam.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
@@ -28,6 +29,10 @@
 
 #define AM_RG_RETRY_DELAY_US			10
 
+static unsigned long long nx_per_slice;
+module_param(nx_per_slice, ullong, 0444);
+MODULE_PARM_DESC(nx_per_slice, "Packed per-slice NX core counts, with slice N in byte N");
+
 struct rg_resource_info {
 	u32 am_slice_mask;
 	u32 am_partition_mask;
@@ -449,3 +454,25 @@ struct panthor_am_info *panthor_resource_group_get_am_info(struct panthor_resour
 {
 	return &rg->am_info;
 }
+
+int panthor_resource_group_get_slice_sc_count_mask(struct panthor_resource_group *rg, u64 *mask)
+{
+	int ret;
+
+	ret = pm_runtime_resume_and_get(rg->dev);
+	if (ret)
+		return ret;
+
+	*mask = gpu_read64(rg->iomem, AM_SLICE_CORES);
+
+	pm_runtime_put_autosuspend(rg->dev);
+
+	return ret;
+}
+
+int panthor_resource_group_get_slice_nx_count_mask(struct panthor_resource_group *rg, u64 *mask)
+{
+	*mask = nx_per_slice;
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
index c07e355c41fa..74acd8ffd289 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
@@ -27,4 +27,8 @@ u32 panthor_resource_group_get_am_aw_mask(struct panthor_resource_group *rg);
 
 struct panthor_am_info *panthor_resource_group_get_am_info(struct panthor_resource_group *rg);
 
+int panthor_resource_group_get_slice_sc_count_mask(struct panthor_resource_group *rg, u64 *mask);
+
+int panthor_resource_group_get_slice_nx_count_mask(struct panthor_resource_group *rg, u64 *mask);
+
 #endif
-- 
2.43.0

