Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D14606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=jmVe0bix;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=jmVe0bix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB045113503;
	Fri, 11 Dec 2026 16:08:15 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011058.outbound.protection.outlook.com [52.101.65.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AC781134FB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:04 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=QH0+gc9JhMQ2FaKM9bTkypk1Udgyd69uNoRpKkSgGIsoPqTZvxsAb4Cyts34L5GAoyuyhJEXOX6ytsm4BNhXCNyWnmx2uDmJrCZjTLy6TgGMonDgfEJopagfMojtlTz+SsNM1XdrY7BlyXimALC4X2JuV27SPJLvmsV7ZGf03vQcZc99KfwLuyKxhXOTCX3RbIEUg6lr2XBrPOl9iLeeM1/8KCsw/VQfrz0EVfc6MNt3n9hTaG3UK34aDdn/6TvKgxAQBeRji4OTEYF+9rXFwETTHFmFCdZzYORIXfdzAFcQ3frLbjfXkNtoVnWIlZgH51Tc0nXcOj+55bFNOr7EkQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80DsRHD6pvDgr2HSeQMWxMHQsDpII9zppk76AhpPRA8=;
 b=MyxlJ9vck40fjZcQauvr1xPrfcId8QY1MxPn5WPHfToptx8aVEnijOzFQveMPWy5EwHXA4S1I8G6MYBwHFhYMrqw4Jx5QZY6x4BbyC/wEWgEEBYUzwBz1rEzwBe0ZRM9c0dHv0gtH5yx6OV/KtOxQIGmBf6d/kFBc73z0ec9BYOLPFhr22tfyvSJwcLHcOjhJtr6FmDNiofoLiMwDnE4ydjLk3Vx5S8icD8JxWnjfL5JTJbiFysEwQmtKw8GRUzr+lface1cHTbkOyrS/WerBjSYY5k/Znr9BvExWNIn8ymaRJq99trKwMiidoOJZdpA5llF0mLw+qMWFpzbg5Yr2g==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80DsRHD6pvDgr2HSeQMWxMHQsDpII9zppk76AhpPRA8=;
 b=jmVe0bixs/THVcca8G+1nMN0AHFaWhUo3aghF67gZ1kdoMOqiLHMGdzVT9lG5Z9En7Q1ZLiO3kVu12IPd2PcXeU0Msec5l37H8XKSH6ZnE45Zzujss7YLDSXOC6vJJnXJIkzCJty3DYwEvnfwzZWrXbpVjk3YWkxMpzsphBRowA=
Received: from DUZP195CA0015.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:5bb::26)
 by AM9PR08MB5956.eurprd08.prod.outlook.com (2603:10a6:20b:2d4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:07:57 +0000
Received: from DU2PEPF00028D07.eurprd03.prod.outlook.com
 (2603:10a6:10:5bb:cafe::9a) by DUZP195CA0015.outlook.office365.com
 (2603:10a6:10:5bb::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:07:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D07.mail.protection.outlook.com (10.167.242.167) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n2YsTVhBGFG+fL9O6aVKwOc/6C+GXDp0NJspAh70yOkrbQ7vDS8kxyZY7YNzB2E0xXaTeNk/1pYmYFQ7Eq6/BeOjTsO6owX9Yq8ayDQ9DtBu9hkjGBz9ZwHVw0Lp/NFP/udtLp3yot+UoxwFm4DfBb8WxKMR6ZlEGQ/CYdxAJYM22s+alaHyw2GwWy2xlnwapgGPPbQkGwZ1qHSt75czgVQSz47mTe29CtNp3+Uidj9icHlGlpvjL0jI2y/2GHsImAvBFqIPD9RaBy/5OOVt7qvGR+XjPE+dLil+nQ4cbfFoDv2PNsJHukPlP/rNWPOa+jSv5HtM59sP0qW6YaWARg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80DsRHD6pvDgr2HSeQMWxMHQsDpII9zppk76AhpPRA8=;
 b=Sc+e2Juttkwj95u6jt6mc/6UTxRoPPxXxIy8gGWocdjNf1oJtHhli6JtX4i1DZk2CgTx7cUwyH59l+5lZMCxQbqTYk/4ouBwCBSSrMoB7ADDvWuxNYkI7aFqxXugRjVQvzdNKsc3bvomn/njkBWL9CqxZlfXfyeH1dAkJWWdwiQAg+ujWGhNjN7YncgdNrhC3MyEsht8nv/l9lSQ8+nCdlE72yII2amZQ1tNJtwNVNpfnezcVLpDk/0D+VecOr33zVvbgBFRsh2arZVfmFjtLJKwVbYiw9t4zoRFD7edzQwtL28GHRioctGR7YTt81P/LvSFh+cKXSbNQ2Oi15iuiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80DsRHD6pvDgr2HSeQMWxMHQsDpII9zppk76AhpPRA8=;
 b=jmVe0bixs/THVcca8G+1nMN0AHFaWhUo3aghF67gZ1kdoMOqiLHMGdzVT9lG5Z9En7Q1ZLiO3kVu12IPd2PcXeU0Msec5l37H8XKSH6ZnE45Zzujss7YLDSXOC6vJJnXJIkzCJty3DYwEvnfwzZWrXbpVjk3YWkxMpzsphBRowA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by PAXPR08MB6448.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:22 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:22 +0000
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
Subject: [PATCH v1 05/13] drm/panthor: Add resource assignment support for
 v15-AE GPUs
Date: Fri, 11 Dec 2026 16:06:27 +0000
Message-ID: <20261211160642.652431-6-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0152.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:188::13) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|PAXPR08MB6448:EE_|DU2PEPF00028D07:EE_|AM9PR08MB5956:EE_
client-request-id: faaa522f-30a5-4308-8d10-593d165d9af7
request-id: a23ece15-c362-4fed-7003-08df57a0d6cc
X-MS-Office365-Filtering-Correlation-Id: bbb506e9-646d-4fcb-c49b-08df57a0eba5
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261022075727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: VhClIC9hSIwXf6GMPR4wpavrnuRGukmWx4DRGUklwotiXWAe8F/bD1O1ktKXfE8EuIgz/i/GTlC3efX6DkyBygHGII3sQfyjtqYYQ2snoFBfsTKr1rQYhyyXCI3QoSHumSU5i8rKu6tPo6H04bQj5a1a9PUjNgSl68HyjGv8rwsxSbTSh7zGjsqzHWm4CzfoREkQVkYuIJaU8D81YQJfQs4YfQ7FqtK7sVwcEu52ulsaG0x+1238JV+2JT6nkEIpadDlZTsN+8m4Poh9e2Rb5G/3ZEbvm2eG7WVmzaN9mwfdhu6+kp98+iJIh6dvEJN5m9BxRmqylfINpanMlA0YaTYyruVeqk3NTJ8GOyXj8HP4McHLizgew0YhC3l9VLzBTWyq2r675NJreuqpqnoTvTl0QLpm+BTrPfyuaPMghsG9eKehzs6mdxXJFHJFfnTEeBnwHYnujk438/SlOZGKuW0jiZ8lzNM38iBrvuh+EQUAj5XaZzyVceh5Vel+sTVBlyMhUhO801GRyqJu51xQs6V/KPlObp4VfFyAOJldFcqkQZq+4NUON/1xDgYHeQVm5ZFKxjFJsE9RGIqqqk07OHZeaUpViJy5T6pK32NoFgKARwZEgp/GezEnRfvyspbtOEln6zJmNIKrXbFRAHRAgNazVFONjQz/dsLh7rY9e/A=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: PPUwx92xHrEl08JQLXFXzyPMvNTqAKgSRtLEI39jPISFy25c9c3AaEhbo9s2XAaweyXJeVgdlMbfzet9hqCOUWyh0zylwfDV+zqgNWYaCUeV9mO6tzDsiaM58B8fYRkbrXdXbkxO6s9fK0BpAp6HmmOSz0kwnGw0ja3lbEQFE/0mDgeaPKlW1+ujJl0OLgdx7p8KpueLRZ9zubYP1XxIb7CKtlvR/omFWWA8bLg2RHBinwbJp3RuQeLLrlfGg4fx23hdbWj4X6x+/oYYcUCjrEZa/FCbxwBWofoDNaHSvM/8ESBe+BZcXGTq2TDEDNZwAAADiBRU8gkT+h3jzGC8ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6448
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D07.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a23ece15-c362-4fed-7003-08df57a0d6cc
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|14060799003|82310400026|36860700016|35042699022|23010399003|1800799024|56012099006|18002099003|11063799006|6133799003|3023799007|22082099003|261026140227099003|261022113327099003|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZaVQ1WN3sSJdRgS/FVw37rUQg6t8k3Jl/RjD2mYMENZ114ymAnqfq/NibP92prsvqXFOCwcBLCgo+GTbPENVGfnkUqb7xtIIogjSi0AbmjUCIiI3ROmPPrN5LTfXp44RQgsp0C0zOPTF2tHc+3pi39RfdNt/ZBW04ou6hPzTzhIH7JOiCd+PjJSLihIdCeS/oeVW6St/49vOKLPKXviH+B83+xCOQz+sVr7YnkRRQyTQGcSlcxKhLQvDzDiEV78dPCgJuRF/VOkNBgDql3wfchcotL7kdrpeCf74lvRab2VWKJH5ieVw6d8Y0JQ1G2JfzfCimlw1x8a9Ut0k6N2oOCtjMSb7Swhf063B0PcWunnKjCBZIGDGEZjzv6jHQGDF0lQfFxNyQmEllFnVF/Jr9izffz12KcuCwf7HwMIRNrOmhIT+YXRGAsmniPUxrIjXt0UaSTI7ZB+D6/BlTJTWMrVIZjAh4JkkSUfx08CwWxiehMc0e0JRWSYwMvw0QpzXgRlzzXNzYJZMKH445TXneD+lu3GlskXWaCoJFj8VlzJqbwGJzOGefBO3VPvmPjMvahbGtMHRDQz+dgeVE6wxIG0nFCD7Mc+lioIL5dyrHKeVoPvAN2vU7p8UxkDxZqFminv0x/i8nrelqhdPpWg/H/ntwn9SFtwc7mlFjbAHyHR8UtcbQhjVludeIqizf3kLF/3hPmbAN04rGczOQVBtQg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(14060799003)(82310400026)(36860700016)(35042699022)(23010399003)(1800799024)(56012099006)(18002099003)(11063799006)(6133799003)(3023799007)(22082099003)(261026140227099003)(261022113327099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BQZpFAMnBo1FN7abOP1mARJ4ZOVYikZ1CBRBdI8rw7MFrzPFqp9YStcCADPGvh39m23CpdzyHifxrK4gx+MFWIKzUApidP/mVboJ4537YWrufQMAP0Txl4uR5ZbIf/viWHEE+rzQukBThX/kxB2twJ56dkpnl77xfHy9DA7jm4N5oywt4BgTiFGg97cYQFRp6vqBbLo6dVqXpBChDIEhcWYM06/Jv7Z6ZOUkc3diJgCGw9AWh39qleTTPJn8LNGtbFm+NvGbcMIgA7i3tP7QrJ4bRnTQsRc88mz8OL3E2ctjpXu/RNZYIJ7IqX2X9EOtzp7srkrYYMhNE/6tN3s5LRkAqaLZthNaz077Og0YY4MxKDVI5alQ3EF/toOwNur3VoaNIrxfhS6FKN0zdDD6WLqFBy7UyOVpnKp4rxUUs21Gn4Yun2NGvpgiSnY/XGJh
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:56.8661 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbb506e9-646d-4fcb-c49b-08df57a0eba5
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D07.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR08MB5956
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

Add support for programming AM_ASSIGN registers from device-tree.

Parse the optional assignment properties, validate the encoded bus and
resource-group fields, apply the configuration during system reset and
runtime resume.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 drivers/gpu/drm/panthor/system/Makefile       |   1 +
 .../gpu/drm/panthor/system/panthor_assign.c   | 147 ++++++++++++++++++
 .../gpu/drm/panthor/system/panthor_system.h   |  78 ++++++++++
 .../drm/panthor/system/panthor_system_drv.c   | 140 +++++++++++------
 4 files changed, 318 insertions(+), 48 deletions(-)
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_assign.c
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_system.h

diff --git a/drivers/gpu/drm/panthor/system/Makefile b/drivers/gpu/drm/panthor/system/Makefile
index 018b569655b6..5ff25b642bb3 100644
--- a/drivers/gpu/drm/panthor/system/Makefile
+++ b/drivers/gpu/drm/panthor/system/Makefile
@@ -4,6 +4,7 @@
 obj-$(CONFIG_DRM_PANTHOR_SYSTEM) += panthor_system.o
 
 panthor_system-y := \
+	panthor_assign.o \
 	panthor_system_drv.o
 
 INCLUDES = \
diff --git a/drivers/gpu/drm/panthor/system/panthor_assign.c b/drivers/gpu/drm/panthor/system/panthor_assign.c
new file mode 100644
index 000000000000..a52fcb80e408
--- /dev/null
+++ b/drivers/gpu/drm/panthor/system/panthor_assign.c
@@ -0,0 +1,147 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/platform_device.h>
+#include <linux/property.h>
+
+#include "panthor_am_discover.h"
+#include "panthor_system.h"
+
+#define AM_RESOURCE_GROUP_BUS			0x40
+#define   AM_RG_BUS_GET(x, n)			(((x) >> ((n) * 4)) & 0xF)
+#define   AM_RG_BUS_SET(n, v)			(((v) & 0xF) << ((n) * 4))
+
+#define AM_PARTITION_RESOURCE_GROUP		0x44
+#define   AM_PC_RG_GET(x, n)			(((x) >> ((n) * 4)) & 0xF)
+#define   AM_PC_RG_SET(n, v)			(((v) & 0xF) << ((n) * 4))
+
+#define AM_SLICE_RESOURCE_GROUP			0x48
+#define   AM_SLICE_RG_GET(x, n)			(((x) >> ((n) * 4)) & 0xF)
+#define   AM_SLICE_RG_SET(n, v)			(((v) & 0xF) << ((n) * 4))
+
+#define AM_AW_RESOURCE_GROUP			0x80
+#define   AM_AW_PER_U64				16
+#define   AM_AW_RG_GET(x, n)			(((u64)(x) >> ((n) * 4)) & 0xF)
+#define   AM_AW_RG_SET(n, v)			((u64)((v) & 0xF) << ((n) * 4))
+
+#define PRINT_BUF_SIZE				512
+
+/** struct panthor_assign_regs - AM_ASSIGN register configuration */
+struct panthor_assign_regs {
+	/** @am_resource_group_bus: RG to AXI bus assignment. */
+	u32 am_resource_group_bus;
+
+	/** @am_partition_resource_group: PC to RG assignment. */
+	u32 am_partition_resource_group;
+
+	/** @am_slice_resource_group: Slice to RG assignment. */
+	u32 am_slice_resource_group;
+
+	/** @am_aw_resource_group: AW to RG assignment. */
+	u64 am_aw_resource_group;
+};
+
+/** struct panthor_assign - AM Assign data */
+struct panthor_assign {
+	/** @dev: Device pointer */
+	struct device *dev;
+
+	/** @iomem: CPU mapping of the AM_ASSIGN IOMEM region */
+	void __iomem *iomem;
+
+	/** @am_info: AM_DISCOVER info */
+	struct panthor_am_info am_info;
+
+	/** @dt_config: Register values from device-tree */
+	struct panthor_assign_regs dt_config;
+};
+
+static int panthor_assign_config_init(struct panthor_system *sdev,
+					   struct panthor_assign *assign)
+{
+	struct panthor_assign_regs reg = { 0 };
+	const u8 rg_count = panthor_am_resource_group_count(&assign->am_info);
+	const u8 partition_count = panthor_am_partition_count(&assign->am_info);
+	const u8 slice_count = panthor_am_slice_count(&assign->am_info);
+	const u8 aw_count = panthor_am_aw_count(&assign->am_info);
+
+	/* Translate device-tree properties into register values. */
+	for (int i = 0; i < rg_count; i++) {
+		struct panthor_system_rg_dt_config *cfg = &sdev->dt_config[i];
+		unsigned long mask;
+		u8 bit;
+
+		reg.am_resource_group_bus |= AM_RG_BUS_SET(i, cfg->axi_bus);
+
+		mask = cfg->pc_mask;
+		for_each_set_bit(bit, &mask, partition_count)
+			reg.am_partition_resource_group |= AM_PC_RG_SET(bit, i);
+
+		mask = cfg->slice_mask;
+		for_each_set_bit(bit, &mask, slice_count)
+			reg.am_slice_resource_group |= AM_SLICE_RG_SET(bit, i);
+
+		mask = cfg->aw_mask;
+		for_each_set_bit(bit, &mask, aw_count)
+			reg.am_aw_resource_group |= AM_AW_RG_SET(bit, i);
+	}
+
+	assign->dt_config = reg;
+
+	return 0;
+}
+
+static void assign_regs_apply(struct panthor_assign *assign,
+			      struct panthor_assign_regs *regs)
+{
+	gpu_write(assign->iomem, AM_RESOURCE_GROUP_BUS, regs->am_resource_group_bus);
+	gpu_write(assign->iomem, AM_PARTITION_RESOURCE_GROUP, regs->am_partition_resource_group);
+	gpu_write(assign->iomem, AM_SLICE_RESOURCE_GROUP, regs->am_slice_resource_group);
+
+	gpu_write64(assign->iomem, AM_AW_RESOURCE_GROUP, regs->am_aw_resource_group);
+}
+
+int panthor_assign_init(struct panthor_system *sdev)
+{
+	struct panthor_assign *assign;
+	struct device *dev = sdev->dev;
+	struct platform_device *pdev = to_platform_device(dev);
+	void __iomem *iomem;
+	int ret;
+
+	if (!panthor_am_has_partitioning(&sdev->am_info))
+		return 0;
+
+	assign = devm_kzalloc(dev, sizeof(*assign), GFP_KERNEL);
+	if (!assign)
+		return -ENOMEM;
+
+	iomem = devm_platform_ioremap_resource_byname(pdev, "assign");
+	if (IS_ERR(iomem)) {
+		dev_err(dev, "Failed to ioremap \"assign\"");
+		return PTR_ERR(iomem);
+	}
+
+	assign->dev = dev;
+	assign->iomem = iomem;
+
+	ret = panthor_am_info_init(&assign->am_info, iomem);
+	if (ret)
+		return ret;
+
+	ret = panthor_assign_config_init(sdev, assign);
+	if (ret)
+		return ret;
+
+	sdev->assign = assign;
+
+	return 0;
+}
+
+void panthor_assign_hw_init(struct panthor_assign *assign)
+{
+	if (!assign)
+		return;
+
+	assign_regs_apply(assign, &assign->dt_config);
+}
diff --git a/drivers/gpu/drm/panthor/system/panthor_system.h b/drivers/gpu/drm/panthor/system/panthor_system.h
new file mode 100644
index 000000000000..c5466b25cc60
--- /dev/null
+++ b/drivers/gpu/drm/panthor/system/panthor_system.h
@@ -0,0 +1,78 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_SYSTEM_H__
+#define __PANTHOR_SYSTEM_H__
+
+#include "panthor_am_discover.h"
+
+#define L2C_SLICE_HASH_COUNT			3
+
+struct panthor_assign;
+
+/**
+ * struct panthor_system_rg_dt_config - Resource group device-tree configuration
+ */
+struct panthor_system_rg_dt_config {
+	/** @write_no_snoop_full: Enable WriteNoSnoopFull transactions for this group. */
+	bool write_no_snoop_full;
+
+	/** @l2c_slice_hash_enable: Use the L2 slice hash values supplied by DT. */
+	bool l2c_slice_hash_enable;
+
+	/** @l2c_slice_hash: Values for the L2 slice hash registers, in register order. */
+	u32 l2c_slice_hash[L2C_SLICE_HASH_COUNT];
+
+	/** @pbha_mask: Bit N selects PBHA bit N for propagation to the external bus. */
+	u32 pbha_mask;
+
+	/** @axi_bus: AXI bus assigned to this group (0 for AXI_A, 1 for AXI_B). */
+	u32 axi_bus;
+
+	/** @pc_mask: Bit N assigns partition N to this group. */
+	u32 pc_mask;
+
+	/** @slice_mask: Bit N assigns GPU slice N to this group. */
+	u32 slice_mask;
+
+	/** @aw_mask: Bit N assigns access window N to this group. */
+	u32 aw_mask;
+};
+
+/**
+ * struct panthor_system - System device
+ */
+struct panthor_system {
+	/** @dev: Device pointer */
+	struct device *dev;
+
+	/** @iomem: CPU mapping of the AM_SYSTEM IOMEM region */
+	void __iomem *iomem;
+
+	/** @am_info: AM_DISCOVER info */
+	struct panthor_am_info am_info;
+
+	/** @regulator: Pointer to device regulator */
+	struct regulator *regulator;
+
+	/** @clk: Pointer to device clk */
+	struct clk *clk;
+
+	/** @coherency_protocol: Coherency protocol. Default is AMBA_COHERENCY_NONE */
+	u8 coherency_protocol;
+
+	/** @dt_config: Parsed per-RG device-tree configuration */
+	struct panthor_system_rg_dt_config dt_config[AM_MAX_RG_COUNT];
+
+	/** @probed: flag to indicate probe is completed */
+	atomic_t probed;
+
+	/** @assign: Pointer to AM_ASSIGN data */
+	struct panthor_assign *assign;
+};
+
+int panthor_assign_init(struct panthor_system *sdev);
+
+void panthor_assign_hw_init(struct panthor_assign *assign);
+
+#endif /* __PANTHOR_SYSTEM_H__ */
diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
index 4383e173ca73..ca16f166bcb1 100644
--- a/drivers/gpu/drm/panthor/system/panthor_system_drv.c
+++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
@@ -12,8 +12,8 @@
 #include <linux/regulator/consumer.h>
 #include <linux/types.h>
 
-#include "panthor_am_discover.h"
 #include "panthor_device_io.h"
+#include "panthor_system.h"
 
 #define AM_SYS_IRQ_RAWSTAT			0x40
 #define AM_SYS_IRQ_CLEAR			0x4C
@@ -53,58 +53,17 @@
 #define AM_SYS_RESET_SLEEP_US			10
 #define AM_RESET_TIMEOUT_US			(20 * USEC_PER_MSEC)
 
+#define AM_MAX_BUS_COUNT			2
+
 #define DT_ASSIGNMENTS				"arm,resource-assignments"
 #define DT_WRITE_NO_SNOOP			"arm,write-no-snoop-full-transaction"
 #define DT_PBHA_PROPAGATE_MASK			"arm,pbha-propagate-mask"
 #define DT_L2C_HASH_VALUES			"arm,l2-hash-values"
 
-#define L2C_SLICE_HASH_COUNT			3
-
-/**
- * struct panthor_system_rg_dt_config - Resource group device-tree configuration
- */
-struct panthor_system_rg_dt_config {
-	/** @write_no_snoop_full: Enable WriteNoSnoopFull transactions for this group. */
-	bool write_no_snoop_full;
-
-	/** @l2c_slice_hash_enable: Use the L2 slice hash values supplied by DT. */
-	bool l2c_slice_hash_enable;
-
-	/** @l2c_slice_hash: Values for the L2 slice hash registers, in register order. */
-	u32 l2c_slice_hash[L2C_SLICE_HASH_COUNT];
-
-	/** @pbha_mask: Bit N selects PBHA bit N for propagation to the external bus. */
-	u32 pbha_mask;
-};
-
-/**
- * struct panthor_system - System device
- */
-struct panthor_system {
-	/** @dev: Device pointer */
-	struct device *dev;
-
-	/** @iomem: CPU mapping of the AM_SYSTEM IOMEM region */
-	void __iomem *iomem;
-
-	/** @am_info: AM_DISCOVER info */
-	struct panthor_am_info am_info;
-
-	/** @regulator: Pointer to device regulator */
-	struct regulator *regulator;
-
-	/** @clk: Pointer to device clk */
-	struct clk *clk;
-
-	/** @coherency_protocol: Coherency protocol. Default is AMBA_COHERENCY_NONE */
-	u8 coherency_protocol;
-
-	/** @dt_config: Parsed per-RG device-tree configuration */
-	struct panthor_system_rg_dt_config dt_config[AM_MAX_RG_COUNT];
-
-	/** @probed: flag to indicate probe is completed */
-	atomic_t probed;
-};
+#define DT_ASSIGN_RG_BUS			"arm,axi-bus"
+#define DT_ASSIGN_PC_RG				"arm,partition-mask"
+#define DT_ASSIGN_SLICE_RG			"arm,slice-mask"
+#define DT_ASSIGN_AW_RG				"arm,access-window-mask"
 
 static void panthor_system_irq_clear(struct panthor_system *sdev, u64 mask)
 {
@@ -247,6 +206,35 @@ static int panthor_system_rg_config_parse(struct panthor_system *sdev,
 		config->l2c_slice_hash_enable = true;
 	}
 
+	if (fwnode_property_present(node, DT_ASSIGN_RG_BUS)) {
+		ret = fwnode_property_read_u32(node, DT_ASSIGN_RG_BUS,
+					       &config->axi_bus);
+		if (ret)
+			return ret;
+	}
+
+	if (fwnode_property_present(node, DT_ASSIGN_PC_RG)) {
+		ret = fwnode_property_read_u32(node, DT_ASSIGN_PC_RG,
+					       &config->pc_mask);
+		if (ret)
+			return ret;
+	}
+
+	if (fwnode_property_present(node, DT_ASSIGN_SLICE_RG)) {
+		ret = fwnode_property_read_u32(node, DT_ASSIGN_SLICE_RG,
+					       &config->slice_mask);
+		if (ret)
+			return ret;
+	}
+
+
+	if (fwnode_property_present(node, DT_ASSIGN_AW_RG)) {
+		ret = fwnode_property_read_u32(node, DT_ASSIGN_AW_RG,
+					       &config->aw_mask);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -293,10 +281,33 @@ static int panthor_system_dt_assignments_parse(struct panthor_system *sdev)
 	return 0;
 }
 
+static int panthor_assign_dt_validate_u32(struct device *dev, const char *name,
+					  u32 val, int max_count, u32 *seen)
+{
+	u32 max_mask = GENMASK(max_count - 1, 0);
+
+	if (val & ~max_mask)
+		return dev_err_probe(dev, -ERANGE, "%s exceeded max (0x%x)",
+				     name, val);
+
+	if (val & *seen)
+		return dev_err_probe(dev, -EINVAL, "%s not unique (0x%x)", name,
+				     val);
+
+	*seen |= val;
+
+	return 0;
+}
+
 static int panthor_system_dt_assignments_validate(struct panthor_system *sdev)
 {
 	struct device *dev = sdev->dev;
+	struct panthor_system_rg_dt_config seen = { 0 };
 	const u8 rg_count = panthor_am_resource_group_count(&sdev->am_info);
+	const u8 partition_count = panthor_am_partition_count(&sdev->am_info);
+	const u8 slice_count = panthor_am_slice_count(&sdev->am_info);
+	const u8 aw_count = panthor_am_aw_count(&sdev->am_info);
+	int ret;
 
 	for (int i = 0; i < rg_count; i++) {
 		struct panthor_system_rg_dt_config *dt = &sdev->dt_config[i];
@@ -305,6 +316,31 @@ static int panthor_system_dt_assignments_validate(struct panthor_system *sdev)
 			return dev_err_probe(dev, -EINVAL,
 					     "Invalid propagate bits: 0x%x",
 					     dt->pbha_mask);
+
+		if (dt->axi_bus >= AM_MAX_BUS_COUNT)
+			return dev_err_probe(dev, -ERANGE,
+					     "Unsupported AXI-bus (%u)",
+					     dt->axi_bus);
+
+		ret = panthor_assign_dt_validate_u32(dev, DT_ASSIGN_PC_RG,
+						     dt->pc_mask,
+						     partition_count,
+						     &seen.pc_mask);
+		if (ret)
+			return ret;
+
+		ret = panthor_assign_dt_validate_u32(dev, DT_ASSIGN_SLICE_RG,
+						     dt->slice_mask,
+						     slice_count,
+						     &seen.slice_mask);
+		if (ret)
+			return ret;
+
+		ret = panthor_assign_dt_validate_u32(dev, DT_ASSIGN_AW_RG,
+						     dt->aw_mask, aw_count,
+						     &seen.aw_mask);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -389,6 +425,8 @@ static int panthor_system_hw_init(struct panthor_system *sdev)
 		panthor_system_l2_config_set(sdev, rg_id);
 	}
 
+	panthor_assign_hw_init(sdev->assign);
+
 	return 0;
 }
 
@@ -553,6 +591,12 @@ static int panthor_system_probe(struct platform_device *pdev)
 		goto err_rpm_put;
 	}
 
+	ret = panthor_assign_init(sdev);
+	if (ret) {
+		dev_err(dev, "Failed to init AM_ASSIGN");
+		goto err_rpm_put;
+	}
+
 	ret = panthor_system_reset(sdev);
 	if (ret) {
 		dev_err(dev, "Failed to reset GPU");
-- 
2.43.0

