Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02006606A690
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FfjThhKR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41FCD10E375;
	Fri,  4 Dec 2026 04:17:01 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25C1510E1E3
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:16:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LpwrnBB69ZN/YUu05NYSH22XCNkCEyZ3JSZDJMWHUIM9ZM3A/hqqWMVWj+nBpqkRe/P6qK6DSK6pXew7DzetVImzTmotbiXU15vTfJdIKnFYYUgXJZ0I3Y13FtAqAQzbCnV+PAOClkcBhh/PGigwBIcfX4RIehmw83lIUAeVMBdfcjRbSu27BD3k9iVMrt0RMQYvbNUX6REYrfcDyOTW0xErZYg9GuiNHckoduLHkclfmWT5p0jBwTj3rzB/s15dEQQ1xIeDlTRyYQfy+mL4WqeCxIdZ5g7cBQ7BNT74Z+2fVf3CUgCBrvm2o06VCoZCnK2EgRhcmukl7lro1vP3fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j9W/YH7V814Bzg9YELeE9bQfvafPWPzdJ7zy7A1s6O8=;
 b=onFSbpa1bxUCer8uzmtMnamK+qJiVzmFNtX0eg2Iqh+dGpfeoeBvUb5N8srHhRoc32qh+h2jVPZLZoeS4KGLBgeYMkGc+YKOevrnV3OykAZmMbvy9wkgJK0b/fCShHu5OWWjkQGGPiRSQ8Fw4M22SOnwXCTL8XbANiyEg/p6mv79OweZSxK+r6C1r6hkEY/vHNkcf8xbMB+LJZGp1WEhtg81j6hL5TZUufz/imI/0CNtqEd6CRVPMxKd4n0uZvBX/Zh5h+kw92HaVREKJU984DHpL91fAnVTEmxWILE4IladSeCFSH8x+b2LdCl3MUYyJtrV3bZVcRNffx621VuolQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j9W/YH7V814Bzg9YELeE9bQfvafPWPzdJ7zy7A1s6O8=;
 b=FfjThhKR3F+BXU6lpjxVDv5L8mxXWaaX/0Z+VyQTdHfWQPSMVjUhXpyl+X0lGAv3djuPl5Q+eWP/GaJbYVB+qgebIciAJ5rS0ruH6C+PNoZxBNOlGf2zFgSMPQ/CxzB6w2uw1XUk+pc1C9U80jl3lf1i1YWWdp2bf4RahAilBah7zSl8UCqpxQDWvJq0fXpRaMfPAUIbCNkd9/kXTEblvPq7bcjz/kVZ2HkTHQG+gQGk+si3VST3mUSqUVrpTo6wmUhZsN8TJ75JO1RUI/Gr/8qR7IQZfFSzgCC75Gx9TEmMM3zVAP6wnosIPNUBG4RYo888ykEM6hzd/++nPYrP6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:40 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:40 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 04 Dec 2026 13:16:28 +0900
Subject: [PATCH 3/5] gpu: nova-core: gsp: cmdq: reject GMC messages with
 inconsistent lengths
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-r000-followups-v1-3-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0023.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::16) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 175695e8-7fd3-4eb7-ed72-08df51bd6566
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: z8HnStufRKo/llxH+Lkuf+ob1uCtOtRAc6Nm4O0J6hcG1e7PyMEwA4F7kZrXpZjx+jc2VVzEJyYzy+jxO/Yx+QFWyGBtWsPtqcsKt9hA7tNtgPxZVSeO7h5jS9ZVPNnr0LCzDlFWWo97dbOPGleAYQ3PD6qiDtaniLJxJpZoUxdEjwylvFG92IYPKihLjjcG6WiDzLFIqCA/0mLyfxBBO5777dvJitYzBHoPlbRXlhg8vqRi//8otC4KPEcRC1md4p0JTXnChZ4S638q72wbOBCCxtFgqEoMujM7l/5IYoTAE0aqJCbvygybFeoisBQxM40of4iqJOJUOdBVJZe51+r3Zj+V5O+XoeiyKuhzVOJnD/65CCHDGcATv4ekajYYaOhWcrRToflsDGdMfmA97+RFrRQXZ7OMOV/b4MfQOjUKLgqZXoPMOdubzvvH9BYGCfLBrltvnVCg7vx+UhAC3a+wVqFJSjUSW6XXFpqOAOU5VQgITgD+6g4NFWqPUQKrXJrwL+HBwZZ5ogmEz37Ua42FpmeQ/xdALX3xM/bwxEm0iwE5fG0KPPoaD1tbXzZq2l0c/8JpQx55pxdPvBagtW1A4gIma+wlyp4xcW0XAyinaKNf0wHPobfU1YsOV8fAHarRW3hitaEXB/Wmp5eAF/nmvyMDTxilBzgXM6TM+IQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUwwa2U5dGgxS3I0bmJRT1FYalp6am9pdEZLRGViQ1ZtbXQrRlRKMk54ZzNY?=
 =?utf-8?B?YVEvMDZndGFVSmhVZFJ6bkNQeHJWVGkweDNoMnJHU2IwamxqQW55VXNvbWVF?=
 =?utf-8?B?ZkljWmVNeXFKdmRvOFY2UUhValZFelYwZDI4NXFCSTdTNEphUVJhQ3NGVnk0?=
 =?utf-8?B?M1l1czNKWUorcWJ4Yk1VTXNLSEsvclFRQlptbmxTMlpSenIvTVNPWnRoWXFQ?=
 =?utf-8?B?MllZZXp4K28vQ2E4NVhmeU8zU2laaDY5Ly9TVm5CZmlSSHQzWHZ3ZW5oTUha?=
 =?utf-8?B?SU9qb2dXKzFsSTVsdlZFZjNSTityNXdtTTVMYkpXdStPNjF1VXdFVHFCbGFK?=
 =?utf-8?B?U1ZCUW0zd2JmU082eUVkZHU5K2NTNEdsdEZwSk1yWThKVWMwTWk0dXpYK0No?=
 =?utf-8?B?bW5xMmtKZDBVT3JLRGxJamd3Y0RHc3A0MTBhdDFxMEwrYnNoWHlweWxIMFhH?=
 =?utf-8?B?cmdCNEtzbWl5QkdmVGZSaHljcUdIdS9ma0diQlB6c3RXUk9mMnNZZVplN2Za?=
 =?utf-8?B?V1grbWRrb2lCR2REa3FuTnJNOUdPVHF2cmFEMlVBTDJnclBKVEpzZG14Nmxr?=
 =?utf-8?B?VjhyWEFjdjJzVUY4cnczOU5Zbjh5Zlpzd045V2lMNlQzT1lKdFRpOFpxWTFy?=
 =?utf-8?B?SlpwNTBGdHVHa014MVdxQ1pnRmZQMGlvRjR1cXJtR3RFMUhZbzF1b2ZwVDJN?=
 =?utf-8?B?T1JLcU4vaDVxaDIxOWhrblVGRWxrOWovakxHR3JTUDd5eW01aUhpS2psZEVs?=
 =?utf-8?B?dE1DdnlGT2R2a3hrRkRQeU1qR2J4Tmx2b01HSG80VE8xVE4xZUxJWHFmU0F4?=
 =?utf-8?B?a1lFTzNWSDdMZi9rQUJINGRjVGRlNnhjNURsQlpSRGtSTHhHK0ZEREIxbWNa?=
 =?utf-8?B?M2hxNnB5YUtrYlJwbUtObnJpYm1GTmYybWg3d2lXUW50ZjdWclgyakdGZ3Bt?=
 =?utf-8?B?UVZTYnJzYmZRYUVnR1Y4dzQ2UVJ3Y09KMEdEUnhmY3E5MTBOS2RIbENKbXZk?=
 =?utf-8?B?OXRHR1FhTEcrZ1Z4YjFweVEyQ3BnWFR0Q3Z4K0o4TnlDaWJ3clBkVW94SWYw?=
 =?utf-8?B?WmZzRTY2T2Z3TlJ6NGJMNmRsd0FEcGE4ZEVVSENXSWFNUUlMUk9PRDk1WUVw?=
 =?utf-8?B?aksvblhIOEVXeDlNcjIxNUpLcEFHbFhISnIyQUhsU3RUNS9CMmhVN1JPSnkz?=
 =?utf-8?B?YnYyK1JVbW5Tcm5uMG5UNWtSRzI2WU1Ka0twemhobWpBK2lpelQ4cE1hT2Y0?=
 =?utf-8?B?OWRDNm9IVjdoSEpkd2VnSFEwanVlTDBGS0VmYlg0alhWcWN3K1N5d2dLRDla?=
 =?utf-8?B?OTVZenNzb1VaL1U3RkhZTmQ0VXVEUW5pR2tMVnpNdGRaRFJUUmFoMVhlK2RK?=
 =?utf-8?B?VDFFWDVCYVhOckRzd09RdlVGOEVMeENoSFFCWTg1eUhhUWthS3Rnb2R4NEM0?=
 =?utf-8?B?VHBDaVEzaklnZkdtM0NKTk5vZHMwU1FHRStrNVNJSTdaL0xqRlEzRjdLYzBQ?=
 =?utf-8?B?V2dLWTZnVGc4cFQyTE5YVlNYbis1YjJ3S1hMN2h3NVg5Y2VCSG9jYkV0QW0v?=
 =?utf-8?B?dm5PUUNYOGVKbTJjQlJjTlVTMEd5cGZRa2xDMDBwZktKL3hHSlhhbHhUSTRo?=
 =?utf-8?B?anZneU1Dc1JmOXEwbUg1WnYvTytuQ0Y5dlBKYi9mWEJwTE5paEJNVmdvV0Zk?=
 =?utf-8?B?MnovRnhHV3lTam0xc3JLUFp0YXdaMFhnZERQbUUxN2JJclFyeGlhTzAwNXM2?=
 =?utf-8?B?SjJXdHBaU3A4eXRQNHhnbGtibXlMUzFMWmo0NzBXbGw4WmNrZC9BOFVIMDEz?=
 =?utf-8?B?V2V2eFplc29RSmd6NUVISzdBQm5nUE53NmRzaHF3NHEycjZ0ZldrTUtaaEZZ?=
 =?utf-8?B?Mng2Q1ZxQnFOVDNPMlllSFNRajdCcFdyREtwWmtmdjl6c2taTzBHWVcvUDdT?=
 =?utf-8?B?NG5oaFVVMDAxUnFrcFgyNk1QaHp0UStXNGpRQzBidFAxWS9NYmV1anpCR2Rj?=
 =?utf-8?B?OUNWYVVwN05RNW44S2JXdkxmdlc1MUROcTlDVk4rSXJORy9kSk5VWlZrTGpo?=
 =?utf-8?B?VzFwS2VqZTFTZVM1R1FmZkkrVUY2NTBLa2krcVZmdk40UW1Gdm00cUVmN1BX?=
 =?utf-8?B?Qk1BTG5CcVpOT0hvT0REZjcxSlI1WTRESnRweGZMZzFSbktERXkxQzhLdFVl?=
 =?utf-8?B?WTlQNmdzMFlPTEh4VGdpc3dob2hOVzBZTDU2a05pVnplTncrTjlrNGUxYTdS?=
 =?utf-8?B?SWdPYm1TeWVnOGdxOG1ha1RmbHVyQ1dLYTVlSmd5aFBKdHF5UUU1Nlk3RDFW?=
 =?utf-8?B?VmpucUl1VjFnbnVaeFVWTG9tSDBSMG8ya0Z0ejdWc3VLMHdwWlFpWFBEVUtY?=
 =?utf-8?Q?eExwzuTUY9X9PG7tZZJsMUmzpcO428P6kT5UyvEZnsPSy?=
X-MS-Exchange-AntiSpam-MessageData-1: Rv3WkRJPMDNPmg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 175695e8-7fd3-4eb7-ed72-08df51bd6566
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:40.3042 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DX2m6nKKUUu6xG5lOttD8v9ANlvi9t/rF0+HYVDWdxc4B6Dfs6ibdYDW1qghwv/noTk2lBhIr2tI2EQ6zPerwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

GSP-RM writes the payload length of a GMC message twice, in the queue
element header and in the GMC API header. The driver currently only
fails when the element is too short for the payload length in the GMC
API header.

The two lengths must be equal, so fail with EIO when they differ.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 0ddd319e15b7..6565a8fb0e96 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -204,13 +204,12 @@ pub(crate) struct GmcMessage<'a> {
 }
 
 impl<'a> GmcMessage<'a> {
-    /// Validates the GMC layer of `element` and returns its GMC API header and its contents trimmed
-    /// down to the GMC payload.
+    /// Validates the GMC layer of `element` and returns its GMC API header and its contents.
     ///
     /// # Errors
     ///
-    /// - `EIO` if the element is shorter than the GMC API header, or than the payload length
-    ///   advertised by the GMC API header.
+    /// - `EIO` if the element is shorter than the GMC API header, or if the GMC API header and
+    ///   queue element header advertise different payload lengths.
     pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<GmcMessage<'a>> {
         static_assert!(
             size_of::<QueueElementHeader>() + size_of::<GmcApiHeader>() <= GSP_PAGE_SIZE
@@ -235,9 +234,22 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Gmc
             payload_size,
         );
 
+        // GSP-RM writes both lengths from the same payload, so a difference means that one of the
+        // two headers is corrupt, and the driver cannot know which.
+        let contents_len = slice_1.len() + slice_2.len();
+        if contents_len != payload_size {
+            dev_err!(
+                dev,
+                "GSP GMC: payload is {} bytes in the queue element header but {} in the GMC API header\n",
+                contents_len,
+                payload_size,
+            );
+            return Err(EIO);
+        }
+
         Ok(GmcMessage {
             header: gmc_header,
-            contents: super::trim_message_slice((slice_1, slice_2), payload_size)?,
+            contents: (slice_1, slice_2),
         })
     }
 

-- 
2.56.1

