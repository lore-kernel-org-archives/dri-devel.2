Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C99606A693
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W0FDebcZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAD7610EBFE;
	Sun, 29 Nov 2026 15:12:21 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0C8C10EBF3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H8t03Kf+8vaFcgaDmEXqrqOSSPRxFNVOdmQtwMmBnMCG2HOFsmiCHmR+n2jSG+y8aAVCX0Icuj1jbek6oMdRkxduW2UAdPAZgsqt+nAt5aoLGVp4TAhMmnT0+qp+PxQtU6iEBfm4VsCPeNqMUzFm05NxIxtLoD+yM8xtqWsdraeHAUxJ3/i781o3seyGARtiHY+Plozney2bMIkuyBlYuqNwPDCZYTfNP3XGmY7FOfCjNQjD5RjXpNv/ZMpaA2DbdFxowRspu0JKOT+JFi/UEvjA/QGpiJXgZ3W4MDIjyNIF0lPoX8qhYl2AkfYGfIDAKQxAXOIpIvpl7NaMiaUKZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssdQ5kpDEU/VlAwoE8KZo60zgI7OcQFbRwGztOhDohc=;
 b=b5EGopYlGQPUzWwiQUow60zjcV4AqNayIayczikdAS5XUDmtBjl+ckjLrACoA15tWII89pZOPFolQOm5j8icFDN/sOF4p1TGzd1YMDvZ+uOMPFTyQ2dLyaXTq+4gzMrlkdI2/cGMj3CHznR6gK2JxOjtT3fpMJXnMGl0lc1x3jpQxahreATbELQvOevau7/txj82FDdvAGnPzx8X2evifTZ8FmA5XJlE8cxt9Fv4epBZ9Fnh9G3H8v/7UFwrVXO1EadRUgC5vxBgNpl8FyJ8FbWrg5uwjKACFWwaO6GLyGn0pBg75KkTgp8UBoRtczBBioOF/LL1cvZlsDRvEElmww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssdQ5kpDEU/VlAwoE8KZo60zgI7OcQFbRwGztOhDohc=;
 b=W0FDebcZpQEkbj+VnhcaN2tBPRIAIqq49pNWH+paG5UXP4mzv85FVCxeePpnMuCT2WZ7pvLvH+l4HdRbE58qkUaiLKoBdq1qvzsGC7joZwncavcS3Wko4exkyp+LGifFP74fmtmcA/pRbxqlbgEbK1paVXinLU2U0mU5to2vm81EOu6l7wd9zJZ08mNMGz1TbtAGolabXITi4oh7JhRm8pPMejlpyz+7+YvufvHRoy/EGAiJcuhtbUDLip+cnYhAeqn9J2KfSVUwVPs8BWy3hoOyeEoV8cVYOKIMHKUqZAp3cK/zA7hC9UQhVzWVNWc8qMe4Op4wQsJjne8xf1vWJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:32 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:32 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:07 +0900
Subject: [PATCH v2 08/11] gpu: nova-core: gsp: cmdq: reduce visibility of
 gsp-level constants
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-8-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0004.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: a57b0a58-cc73-4625-a08e-08df4e2b0d65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: oRp0DGBjKzohVN1y8nJ/+rMoL1bK4JlGI3hvEqm5EZ3TStkPfz3GM/f0eXtdYU2J7b2aBy1LteqHRBhBb0MZvAyMiIYZVmSDyeXhmfkT2WK2g/PPKsGI1XrStQn/xxHjcAZIr3pdVnuXPcbJbcR07piHT/C0xB1f6DC8JScl+7p3RRWFtBTq9oaYnr8x454DvRFPT8ZV7TOgEVFUqCqFP9fCFqgEaW8/nI6mmM02cLzimbp06TwEd11iE/Efgo48+OkR9OpZYZMx6byuSRdn1ag/zpT5Il5PNzDXFnxlmduQJVjGTISUvS95O6UCbx95rbCMLfHY7O78Y1HT8Tfj+6JPeMvXu9WH1ZWPVH9Qqg3IuUp00L/oaBjZBzo7Jg+imLwhuOpQ4q9kupyn0ezQfStXxb+EFPJdO6tCUpQRWN73BTL/QMIdrRzuxkaKho4l6O5Awra+fkan48TOfGQUCKbZOzkkYWe+o4Meit2yEpNxYzWNB0zo59g9BbuoCRPNEFLk3OEHPHEOo2LyQiq9v4/EF1E87kPQ76rGDVvKoIua2EdC9I+wFlQly7XFm5q8DzEYH/19WWVODwO7cwjI/I52F0qHx7quANzvC8t5CIv0Pweb+TfxRq87aoMKli2o+KOfiIeqU16NBC12vKZokgw7rrnQl+p9rABEt28vBXM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RnZONEQ3MVpGNHRHVUc2WkxyVXBKUGxCQlR5VHN0NU1BeDA2SE9HUTh6N0E4?=
 =?utf-8?B?eDQ3RjhWTEgxa2Q3bGx5YkVDLzBMc1dQVHNnRkFKRkZGSnRSTkg2N3JjRDJu?=
 =?utf-8?B?dDNoblE5TG8zanpnVksxaGxZcENPN01IZ0o0UnRGTWtlZ0l0bU9ITkxmQTc3?=
 =?utf-8?B?eXNKVjBJSFFuMHRQVUROZ1BodTZLK28xZE1nMUJCY09Sckg1ek9sVlhRTWFC?=
 =?utf-8?B?WmplRmhwVE5aTDgraHQzRGxmWlBCQi96OEVORWpUNi9HNzNkdGtadW41YVBM?=
 =?utf-8?B?dEZVL1hzL0Y3S2x3NkZmcnlyWUozZnpYbmxiSEVSZzFydXREQjIvdjEwcVdD?=
 =?utf-8?B?NEwvNzdsZjlOTFN4dS9TOEx6T091dTkxL0ljOGdOMWI5TjBFZUlkTTRQZzF0?=
 =?utf-8?B?eW1HYmhaZWtXNFprOTdNSlh6NVdQVGhKZFdOT2lYOWRZMUV6YXVjV0NaRlBl?=
 =?utf-8?B?TFA5cGxGbWs3SVhPUEVyZVdFM2VCbjdZTUxwa2w0cGVTTDBvblNaS2k3dUNk?=
 =?utf-8?B?aGx3dzRjS3BsZ3FRMzU2NVdwOXJDZyt0WUFYZzNZNytSdnNkRGpLL0NvRGFS?=
 =?utf-8?B?ZGVHWElJL0gyZVRzR2RqTzh1NzVZMEFrb1JyWlRySTdTcnZPNmNOZjJtYlc3?=
 =?utf-8?B?TURiUzViL3VkV21vZ1ZETUFVbjU2bmlGTnR4MGxVWVZIc0s1RlNYNTV4Q0R6?=
 =?utf-8?B?c0pmSi9QWW02dlp3VWdZU24zd1dFUS9aLzBHQjh0SVNRMG9zYmFIeWdRQ2Zu?=
 =?utf-8?B?cEhuMHBWTkliV3VoMDM5UHVPRXdQMHJjS09XRWNQV2hma3g5MnorWFpEc1dt?=
 =?utf-8?B?cmVCK1cwdFp6UnlNYkNRUTUvMWlpa0RBK2Z4VllzSi9jSlJGRlNCVUVOaCtj?=
 =?utf-8?B?UnJUM0xjZ0NrcElXQU92MjIzWEVhZHl1WjhPR0FvRTBFbXhSSlFnRnBpemJ0?=
 =?utf-8?B?b0NiOGtUWGVLNmlqNFNwZElHZGRCVC9QQUczcnpram91YXFLeGpreUlwSjFp?=
 =?utf-8?B?TGFQVVFtTGFkWTdLWlducExSUEt1ckpyQkNyeVBOUm5RQWR6WWI3K2R0UTFj?=
 =?utf-8?B?eHZkcW13QTdMMnRuSW10eitrRFBESHZ5ZjlBSmNLYjJ3bGQyWGkyNGlPcytK?=
 =?utf-8?B?OE9qVXpoMHF3djBRak00dnNJZ0pJL2tBalhXcWw2UWVYTkZFNTkzOVp5TVIw?=
 =?utf-8?B?NGhzUytsUG1TcnNRL1BNbXluNXZnWUZPSGljeXhlWS9YWUFrVGw1RENJZ1BK?=
 =?utf-8?B?Tmd3WlRkTGpqYWhndE5qN3d4ZXVFQjRqSG1DK21EaGN5TmVKWW52WHJZcjgw?=
 =?utf-8?B?WWY2ZU5BMWRFVjB3ZTloOFVVKzlrSlI1Z3VtTWc5MFZ5ZUtyOTRWbnBvbVZI?=
 =?utf-8?B?elg4SkhiQ0NQMk9KdE1JN0dKeXg3ME1ycUNFOWtYODQvR3Jzb0xOZmZ5Mkpk?=
 =?utf-8?B?NG90VTJRckN4WlV4Nk9KVTQyZDVGa3YwQzVvaFdqbnFmdURGMjRLWm90UzVr?=
 =?utf-8?B?emhhTDcwRTZaSXhPWnJJWE9XdFhwSEd1TjlVSUExd2UrZW5IaHFLK3pXQ3NZ?=
 =?utf-8?B?c0hsMFNVclFnRzd5bldxUTJjSlA2UHBUVTVQOUYxL1VhK2M1RWh4Wlh5dkxF?=
 =?utf-8?B?YlBRMHU0b3hRRCttWC9qMWNRcUh3TlQ5ek1jY01HVmVZWWNXOXRsSUgva1Fo?=
 =?utf-8?B?S0JFclVqSEZUYnpyZStieTg2bFpaVG1vQzY4VWNDWTdhZW5vOWFRZUJZckhX?=
 =?utf-8?B?dVIwMCt1cEFRRUY2TG9ES0pISk5tNXFVcXIxOGlaS2VZM1U2bWg0YXc5SGE4?=
 =?utf-8?B?U0ltQWxhdnZhenBibmNSeTVLak9mQlQ5djFzejBIMWVFRGtHZFlFNklRNDgw?=
 =?utf-8?B?MFR6TDFvbnpQdllwKzJqU0N2TnU2OXFSTFlISHo4TllMT0RVSitLWHV1NjBR?=
 =?utf-8?B?OGwwOEpMeFdCWCtCdm8va1NYZ1FNMVJ3SFNsNnd4azJEMnY5bWVaZ2lqc09Q?=
 =?utf-8?B?bko0bVF3a2xPek1FWmtvbS9wdU9KbDAvdllNRWdrWnVlb0Z0cmZuSGxGV3ZQ?=
 =?utf-8?B?NHlZNE51aGt0TWIzQ0I1emZIYURDS093c2txem9VYjR0RjQ5UkprK0JSTGJa?=
 =?utf-8?B?NnRqbjJ6UTlMbnQwYVNBWUFVbHI0b2tkZDl6aUlDUnA1SEs3QmlscVhYbHJr?=
 =?utf-8?B?S3ZXOEVDbHNmc2x1N2JqaDJaM0xCRjZucExMdXRBa3VDV1BPZCs4SVc1ZDRi?=
 =?utf-8?B?LzNaamJRWHI5OFViZVJtaTZqSWtwUXVhSDkrdnZ2V25SOXVNa2hncGw1R0Rx?=
 =?utf-8?B?aGZuNEhzQ21DcG5Xemc2NWtRaSt3RGdWZ2wvMS9YUk9lZmhKT3BXNll4OWNP?=
 =?utf-8?Q?kKo1imoOeFftgg9LJ2/vf7QZ8MCKYx0yTnuczdEuvVio/?=
X-MS-Exchange-AntiSpam-MessageData-1: 5U2T23s+ohlLPA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a57b0a58-cc73-4625-a08e-08df4e2b0d65
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:32.7196 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qkfb0k/wH5jUseGfZJER2Z9Xo3tvuYvj4zJDED1RJYuj0+kIW7X29zcUr9bvqT6dfa8m7SKIowKeYNWYjtcWlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These constants are defined for sibling modules, not the whole crate.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index e2b9a5383a66..2cdf8c1f7189 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -84,7 +84,7 @@ trait CommandElement {
 }
 
 /// Number of GSP pages making the [`Msgq`].
-pub(crate) const MSGQ_NUM_PAGES: u32 = 64;
+pub(super) const MSGQ_NUM_PAGES: u32 = 64;
 
 // The queue pointers are wrapping `u32` counters, and the slot is
 // `counter % MSGQ_NUM_PAGES`. For slots to remain contiguous when a counter
@@ -474,17 +474,17 @@ impl<'cmdq> Cmdq<'cmdq> {
     const POST_PTE_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq);
 
     /// Offset of command queue ring buffer.
-    pub(crate) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
+    pub(super) const CMDQ_OFFSET: usize = core::mem::offset_of!(GspMem, cpuq)
         + core::mem::offset_of!(Msgq, msgq)
         - Self::POST_PTE_OFFSET;
 
     /// Offset of message queue ring buffer.
-    pub(crate) const STATQ_OFFSET: usize = core::mem::offset_of!(GspMem, gspq)
+    pub(super) const STATQ_OFFSET: usize = core::mem::offset_of!(GspMem, gspq)
         + core::mem::offset_of!(Msgq, msgq)
         - Self::POST_PTE_OFFSET;
 
     /// Number of page table entries for the GSP shared region.
-    pub(crate) const NUM_PTES: usize = size_of::<GspMem>() >> GSP_PAGE_SHIFT;
+    pub(super) const NUM_PTES: usize = size_of::<GspMem>() >> GSP_PAGE_SHIFT;
 
     /// Default timeout for receiving a message from the GSP.
     pub(super) const RECEIVE_TIMEOUT: Delta = Delta::from_secs(5);

-- 
2.56.1

