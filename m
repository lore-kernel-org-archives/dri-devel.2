Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CDE60A2614
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KSiUI/q7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22BDC10E58C;
	Fri,  4 Dec 2026 04:16:51 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8368310E1E3
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:16:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibkv99m16xftnwGEsBjIvyT2be5QTf2n3dHrWUE3HoL3QxS1QFhcKik9/IErKLavTIq2QO5VQ8rWPpBqr5STlOvCq/bVbpcz48xz5qMFUcmBHzK2XBVpBYu3DzuF2KWoJUIIf1uX0tgXQIuO8QLnfHfXNKSWnmLxbtX8yJy0m3kRVmG3HOft/bQoIkE6wKOMDv25GPsWwWgkcmbdYn7qFlNvjU6yvUhcO/LkXNio6X4D0/WKmBkHVtLlsSojQPh097w5XrvaSrJDe2NR+G+KCSjrpYSee3ccQELuxiSvCVZ3+bgayPknHHHb1Qfj846DQJskA1OzxIAVFBDQB+pCyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ue2IVEWS3vG8RyzH2PJ4WZQN56yjDlDMMelVgw3aABw=;
 b=V3QgrBuqjKx+whmJBxaZMFM0ppbSKRQPWg11aZVCKVQ285Ml0we+xRNQqq4QCXrBYif0XXWyqcWWiyJNKgICghsMxOyWuwSPweWeQ/bFV9Bh3ZV7leCs3NJM2nDib+Uz6OF5uZEkg0ulFvViU4MlopnQ3RwvC9eFRNfZ6yoK2v3SRTWfy0mdHwTOSJpUb2ISa+BtCXjDr6HU0Niq/bNdfLc8zBjDw9rwmZzlOfbdXeTIe75PElncYzRgAN2iqRX1zQnYL+ztIx4opx7YixfxP/7xIhvvLWeGmjTrCAzQocdlmfd2yLfm7PzgvcXXdX+n3C0zmKyxtJ41dfTTzckhiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ue2IVEWS3vG8RyzH2PJ4WZQN56yjDlDMMelVgw3aABw=;
 b=KSiUI/q7ROnQXhtYI8By1piT2eccybZarCIimZZOk+atycURnkoS7kObt0T0qvNrKli7ZditO0upg9ZHCGSsuIz2TdJGhISZ/Z+DdpdvcebTYDAo7cwdYeAhKIigW6VJZzHmgM23BpaWN3AIZEWp8xvR218XbM/lI8bSyC1+LdgHPM7mK5qAuyiFsn6ozl8SkTzJaWIR08t6evEr9Tof87+Teu9HYrFleaL0CTOjj6Q0hplp7daahThyN1TyiGujcAOpz1RaecFjasg0y3bDu5br0SMVx1YXQkGUyRnuOsTBm9DbMOY71JQ0caiHqV5eat/BV/UbrfQxIVvMrnj9mw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:34 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:34 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 04 Dec 2026 13:16:26 +0900
Subject: [PATCH 1/5] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-r000-followups-v1-1-17164ae87e31@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0035.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::11) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: f6548cac-1f41-4ef3-824e-08df51bd61a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261022115727099003|261026140227099003|261026121527099003|261022113327099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: zIN+MYo/7lqKkNHcpAHd/Nz/MdMn2TuG1qzcCexMCTt5CnjM/+G5/d6x7wU5j3TgZOVTRALpN3lCcsOUhLN+jvN4yadQqk4K6aXJLt/sHziRofgi0fMSYfynJWVgTPmpFYnSbk94/xnavDgcyIQxGu6FSCzDgoSAFuI7+9v1SKdo9H8tgGOydqUhjGIFc0cGSlN6q/3/rLcAv39TcEM5/mjI5qoLdLXJrxrHX602GmoT6UOef1R9TUFx9ZmjeuKhkfNTgnMW7gHacXuRANJVEvC+QG5rT56Lhwiop0sLJJg9Y7aDcZoD2DdUd/65EZkCKPMIpMt5cbhUgKZv1+mNdA6lhCZL8HtQO8PpilROemUXu6nRk22rWwNv1pB5PTiz/6Ifpl4e9HdX5CG/vRdX7W8rPL3oK8+8dwyq9Fxo4iVnZfaW9TylxBh7PnTeWvJ/5ZV5jmKBcNMcKc3E1ppNXO7aQbEnwjoPkzYS6quLFvVbHFbqrC8W+G64kd6wf3OEsnX8maaSZf+e2PfbcalnRnPVZ7kFS8NRKTmtasLJ2TFeWV6uOx1YI/T2fVxDM+QrCSv5wKvXWHsZkEZVmsEMLJrDXAfzKQZBW28aeAVkI3YFN55n02JPvovte/Pv/vtRmFtUnke1cdYSsphrhm8xM8SQW0/v0Hk45D39MhtBoh0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022115727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ck5ocXdLTWhieHpHL2N1SzlubkRGVGVOK2JBc1p1SDlxbkgrK3NsNDRRL1R6?=
 =?utf-8?B?clJyRnFzc2tsZ05ZS3ZkU0VQcU9zVG1CUS90MnZIUTNtTkpyZjlWSGtnSHZG?=
 =?utf-8?B?dnJ5K29FQWlyMEFoVEdZUFFibk1KeisvbTRBV1lqRjRPMnZjRmJTTzRmWjdn?=
 =?utf-8?B?ZDM2S0JoekV1L2pUcmt0RFNHOEFXVVNIcmx4UDArOTM5OXplTTNscHlxUEFw?=
 =?utf-8?B?bUhXNldHRjZFRmpDRnFDNFF5ZE5ZR3BFcUpUWU5LMUtSaGp4M0lldkt4TzJ1?=
 =?utf-8?B?eWRrbFJGZzg1UWlGMTRyWUhrcFBmM2U5ZzhzemdwZVl2OGF3Q2FhTW5RRDBC?=
 =?utf-8?B?OTlQdk5SbFpOS0U1NExqK0dnK2tseDV1YlVTaEQvVG4vZ0pabTdYYWJEMFBa?=
 =?utf-8?B?ZkpaeEhkNm1MZVNkaWpWZXo3L2QzT0NleVBrZ3Q1N2Ryc2dsTTFuV3VjMHJw?=
 =?utf-8?B?Q2JtampLZkpxcnV0cy82eE82TE9vaUFqYkZOTmdZQ3ZZSytPeldkdHFvTGx2?=
 =?utf-8?B?VEdMTFVlOXI0MjcvK3RHQkVpQWoxOW5NY1YyY1JvWXZvTTJYOEVjYlo2Mi93?=
 =?utf-8?B?UDdaaUFPeXU2MHkvWFZXeHRxbkRZQ001SDZ0bFoxejZ1T1JJZXBRMnJwaFdK?=
 =?utf-8?B?eVZDMk5CcHF6LzFDYzBTeHgyTlVrNnpnaHFMdzBiTUdkVVl1ZExKYW0xV2tt?=
 =?utf-8?B?WTllRlI2Z0lNM1JBV3BMMWRwZ3NuSGIzYmwwVTJrczVGRFhsVk9Wb1BIQmk3?=
 =?utf-8?B?SCsvWk1zWnRsNHBhVGlnM0ZrbmlMVXJBYU43aGxkVFJic1ZzVVhqTmthU0lG?=
 =?utf-8?B?RFk3cGQxalVxend4MU1GdHh0QVJlcHloenhmbS8rWW5xZmMvZEdSODR0cnpO?=
 =?utf-8?B?UW1YWnpJbi9FMVBscVNjN2JBYmVrSC9GcWVjMUFSdzA5Zm1YTER0endtTEhQ?=
 =?utf-8?B?Q1Z3MjJwbktKc0ZxUU1TQWdhRFE5VFpzMTErd0tsR1huRzdEQ3NuMXI1ODk1?=
 =?utf-8?B?N0x4OGVEcVhPTHE5SkkyeWRldi9EanpKcGlPeWRmVXNreHlGWEhTd3NlY3Ja?=
 =?utf-8?B?WlNUVXhCWE4wVXF1Q0FQZ2NselRPR1ByalRxN1FkYTM1RG53YnJKcEdGY3kx?=
 =?utf-8?B?Y1crL1RPbzJlYWdTZ3QvVHRoNXpuU2o4MFl6Q2NRYVE2SCtCR0liTUxQZysr?=
 =?utf-8?B?T05yYkFTYjR2bUpybnVtTmxvQmIrd2U3NVRZemFrem82VlhDL2d3ZW15emlT?=
 =?utf-8?B?K3hacVhQRjNWOWpxL1AxcWdacUphelZmVFM4ZEZiS2lmTllSTW9Nd0Ziamk1?=
 =?utf-8?B?b2tJaTBFazZGRGxsa0JDMG5HTTJXbHIwNmpuYVFBazV4aDh5M3N2aktEOWlQ?=
 =?utf-8?B?T08xUHV5UVNaYkhDTUNFKzRGZkhZTWgwNTVDeEV0bXBnSW1ONVVoeUpwSW96?=
 =?utf-8?B?ZEhGUUlLbzBBci8vRUw2TmFQVDMrWS84NjlzSlpiOG5hNFc1ZTlaczhpVzJX?=
 =?utf-8?B?MjhxdG1zbnhDeDlwaHAwaDlkRWhKa29ZMnBOV2pPZUZEVTVmSkF2eElZZ29m?=
 =?utf-8?B?VnJGWkFycE9sZlUzb1puRkJPWVR5bzJINGlWcVo5V1JEU2tPTFpjOWgrNi85?=
 =?utf-8?B?YXpldU1qcTVFcGp6WXJyeUJsejJTM0tMNnVLejlUSFB4M0pnNkJ4WVhoc0xh?=
 =?utf-8?B?SVJ1SnlSV2E5cTBtV2pKajRTS0Rnc2F4TmF0TDBPcXpwQW9Ra2dDditnTHIx?=
 =?utf-8?B?WW1NRyswQmZLSUtxK2FNdllZZXl0ZHZGZ0FhTmVVWlorclA5QTFUUnJtZEhG?=
 =?utf-8?B?RFBweVl4RnZydDZxVG0wRVFZbkF4QjJCWnA4ZjRacUhQSll2MllLMVpVZDk0?=
 =?utf-8?B?WXhYRjZtM3ZlNDI1dlM5cjloMDZTQm11d0Q5VXEzSENKdWlHbnAvTkRTTy9i?=
 =?utf-8?B?cnlYUmRpTXZvWHZzWU5sK3ZPRXFYL0EzamJzdXFGeVV6Zy9GUWovcHROZzJr?=
 =?utf-8?B?SkZXYnZWbSt3b0djTU9md3FyYjRpR3N6dHZMcDluUnZEdlFHdW1SYWRNditz?=
 =?utf-8?B?RTVUdG9HQVRsd1UzNjlmVnJvUkV4ZjJibmFaaXdNOGxnQWxyU1FNc3M0VGUw?=
 =?utf-8?B?RzRaaGNCdTJENXZqYkIrc3VWRmZUZnd0RkZyUStUYTQ1a1AvRjJ5SzhxeHYz?=
 =?utf-8?B?dHBTSUliWkpZVnRUSm5xTjd0bWQ1b0lLd01hRGEybXU2R1VCalRFQnlXKzNn?=
 =?utf-8?B?NHd1M3dTYTlxaEhZN3A2VGtpR2QzUm9lcFBBbkRndlRpVmxDRDlrZktrQnFy?=
 =?utf-8?B?bkcwTkNnOG9MbnFvTEhseHZteGZOWWZDR0hGZjRpdjlGUExsdzh4K1RCNXBj?=
 =?utf-8?Q?P6emGVQhZpOc4QcwM06NCR7KZNsz9aJi7I+YN0YBhwsFE?=
X-MS-Exchange-AntiSpam-MessageData-1: wacU8REE6M3SQQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6548cac-1f41-4ef3-824e-08df51bd61a2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:33.9733 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6h1mIjQcBAEWuFh+DPdT4WbvV6oJmyrhglV7Nzvuf4yg/AWzie/IVn6FtwTaygE0dSxdjRSyY+G3BbQum5+lIg==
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

The FRTS offset sent to FSP is still computed the r570 way: an estimate
of the memory reserved at the end of the framebuffer plus the PMU
region, aligned to 2 MiB.

OpenRM 615 (kfspPrepareBootCommands_GH100) starts from the 128 KiB VGA
workspace instead, and aligns the result to the 128 KiB WPR granularity.
Do the same in Nova.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs            |  3 +++
 drivers/gpu/nova-core/fsp.rs           | 19 ++++++-------------
 drivers/gpu/nova-core/fsp/hal.rs       |  4 ----
 drivers/gpu/nova-core/fsp/hal/gb100.rs |  6 ------
 drivers/gpu/nova-core/fsp/hal/gb202.rs |  9 +--------
 drivers/gpu/nova-core/fsp/hal/gh100.rs |  9 +--------
 drivers/gpu/nova-core/gsp/fw.rs        |  5 +----
 7 files changed, 12 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index 5ceb7760c78e..4893a36d05a7 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -327,6 +327,9 @@ pub(crate) struct FbSizes {
 }
 
 impl FbSizes {
+    /// Size of the VGA workspace at the end of the framebuffer, in bytes.
+    pub(crate) const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
+
     /// Computes the framebuffer region sizes for GSP-FMC boot.
     pub(crate) fn new(chipset: Chipset, bar: Bar0<'_>, vgpu_state: VgpuState) -> Result<Self> {
         let hal = hal::fb_hal(chipset);
diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index 5976a1730981..23150b5f7648 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -253,19 +253,12 @@ struct FspCotMessage {
 impl FspCotMessage {
     /// Computes the FRTS vidmem offset for the Chain-of-Trust message. It is measured backwards
     /// from the end of the framebuffer.
-    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
-        let mut offset = hal.fb_end_reserved_size();
-
+    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
         // As per OpenRM's `kfspPrepareBootCommands_GH100`.
-        if fb_info.pmu_reserved_size != 0 {
-            offset = (offset + u64::from(fb_info.pmu_reserved_size))
-                // This must be aligned to WPR alignment (128 KiB) and be at least 128 KiB in size.
-                // 2 MiB satisfies both.
-                .align_up(Alignment::SZ_2M)
-                .ok_or(EINVAL)?;
-        }
-
-        Ok(offset)
+        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_size))
+            // FRTS must start on a WPR boundary.
+            .align_up(Alignment::SZ_128K)
+            .ok_or(EINVAL)
     }
 
     /// Returns an in-place initializer for [`FspCotMessage`].
@@ -277,7 +270,7 @@ fn new<'a>(
         let hal = hal::fsp_hal(args.chipset).ok_or(ENOTSUPP)?;
 
         let frts_vidmem_offset = if !args.resume {
-            Self::frts_vidmem_offset(hal, fb_info)?
+            Self::frts_vidmem_offset(fb_info)?
         } else {
             0
         };
diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
index f2de7cc296ce..600121770b07 100644
--- a/drivers/gpu/nova-core/fsp/hal.rs
+++ b/drivers/gpu/nova-core/fsp/hal.rs
@@ -20,10 +20,6 @@ pub(super) trait FspHal: Sync {
     /// Returns the FSP Chain of Trust protocol version this chipset advertises.
     fn cot_version(&self) -> u16;
 
-    // TODO: consider moving this into the TLV firmware metadata when ready
-    /// Returns the size reserved at the end of the framebuffer, in bytes.
-    fn fb_end_reserved_size(&self) -> u64;
-
     /// Return if the bug 3957833 is affected
     fn is_bug_3957833_affected(&self, _bar: Bar0<'_>) -> bool {
         false
diff --git a/drivers/gpu/nova-core/fsp/hal/gb100.rs b/drivers/gpu/nova-core/fsp/hal/gb100.rs
index 7cf53aa3d1ff..42f5ecfc6400 100644
--- a/drivers/gpu/nova-core/fsp/hal/gb100.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gb100.rs
@@ -1,8 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::sizes::SizeConstants;
-
 use crate::{
     driver::Bar0,
     fsp::hal::FspHal, //
@@ -19,10 +17,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
     fn cot_version(&self) -> u16 {
         2
     }
-
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M + u64::SZ_128K
-    }
 }
 
 const GB100: Gb100 = Gb100;
diff --git a/drivers/gpu/nova-core/fsp/hal/gb202.rs b/drivers/gpu/nova-core/fsp/hal/gb202.rs
index e380bbc5d58d..1091b169a645 100644
--- a/drivers/gpu/nova-core/fsp/hal/gb202.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gb202.rs
@@ -1,10 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::{
-    io::Io,
-    sizes::SizeConstants, //
-};
+use kernel::io::Io;
 
 use crate::{
     driver::Bar0,
@@ -24,10 +21,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
     fn cot_version(&self) -> u16 {
         2
     }
-
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M + u64::SZ_128K
-    }
 }
 
 const GB202: Gb202 = Gb202;
diff --git a/drivers/gpu/nova-core/fsp/hal/gh100.rs b/drivers/gpu/nova-core/fsp/hal/gh100.rs
index 7f6c8e404f30..f00ca29ca2d1 100644
--- a/drivers/gpu/nova-core/fsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gh100.rs
@@ -1,10 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::{
-    io::Io,
-    sizes::SizeConstants, //
-};
+use kernel::io::Io;
 
 use crate::{
     driver::Bar0,
@@ -31,10 +28,6 @@ fn cot_version(&self) -> u16 {
         1
     }
 
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M
-    }
-
     fn is_bug_3957833_affected(&self, bar: Bar0<'_>) -> bool {
         bar.read(NV_GFW_FSP_UCODE_VERSION).is_bug_3957833_affected()
     }
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 48e0ea6aaea9..4fb150dfba8b 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -239,9 +239,6 @@ pub(crate) fn from_sizes<'a>(
         gsp_firmware: &'a GspFirmware<'_>,
         sizes: &'a FbSizes,
     ) -> impl Init<Self> + 'a {
-        /// VGA workspace size to reserve at the end of the framebuffer, in bytes.
-        const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
-
         let init_inner = init!(bindings::GspFwWprMeta {
             // CAST: we want to store the bits of `GSP_FW_WPR_META_MAGIC` unmodified.
             magic: bindings::GSP_FW_WPR_META_MAGIC as u64,
@@ -263,7 +260,7 @@ pub(crate) fn from_sizes<'a>(
             gspFwHeapSize: sizes.wpr2_heap_size,
             frtsSize: sizes.frts_size,
             gspFwHeapVfPartitionCount: sizes.vf_partition_count,
-            vgaWorkspaceSize: VGA_WORKSPACE_SIZE,
+            vgaWorkspaceSize: FbSizes::VGA_WORKSPACE_SIZE,
             pmuReservedSize: sizes.pmu_reserved_size,
             ..Zeroable::init_zeroed()
         });

-- 
2.56.1

