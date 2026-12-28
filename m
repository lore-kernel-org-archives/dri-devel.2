Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB4D606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PTvt4mAW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3D0510EF10;
	Mon, 28 Dec 2026 14:26:06 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE72310EF08
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R81GWd9cIVGnMjeRJLzEOJFooE/o90FwyN22eAnwa6XhN3f38Rpf8Uj0t4xpzMmmOcj8GmPoew7iHlsTOl7UKoNsza0aEco/ffDYHHmQIGam6a9Vtlfs6Z/RYwVRsp3d5qwlxIg4Zm2ViFHS4QSlKhJ17enYq7T+lCRObJZZs9HtTo81QBnajpifxM+jJmvB1uB36hvfRl31Q7uxptSrh44Wux+nKPlrpXxrWgyw8AI12oCGzUH4unfaTDCUauV6OS4Mzmjy+37HdUskJuIdDfBoZcDC388LOrRyFz12T96UyRKTFzagcFNjsrSmRdtpHn6F5VEgQsIX6HnnP8hiig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jiZ/yVZxLXOcGdiqsw1vpQbu3d4i+nbPZzjWgVUQVwA=;
 b=pHp/oR6HwuXGZQxyVoLe3v4xtBkhvTIiRwlxFnxJUGTx2DeEo9Y+g1WI2zvK1OanABEOL740niL5xWZbjzbKiNVEHAVcqQoOSjOCUokEt9GsNwbwGhyxv44kj1M9bSbbCrokc6rVYospYJbTZ1HEf8zpOT4xafoma8/QV3nA//XAjrH++gk+jf53syzrefkCaKGH2FveRlk3UypenCKbWAE/NwuTEIgpOeqTlzIknWfy05vtDZ6oO2Wv+QH/TZVD5Mhbz29M/HCSERfjd+XCtXub0RTfVdkExizdhro0V9TwOB2VZ8I4C2kG42hqKtWYBOkFw6u0k2ti4IBKZumxSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jiZ/yVZxLXOcGdiqsw1vpQbu3d4i+nbPZzjWgVUQVwA=;
 b=PTvt4mAWLRzIJD/yZoT5AbKwMbhd4zNlzbFiGbNUTsrvJ+RqZFTJcR3dxGJqAU6YQLhHB341YiVAFmlJCo0vHnpZ8KCxYhcWt2S6ZmJ4O0nqLr6HHjLTOtQi3MC0UgLK5TkTCEOu0MG9T/1IIsvGdNOYcfQmzzi0ckx78ZY8gLq86p7BUZyLfn9uDI/hj0seBs8ZwbzX8nOW0rYBO7aXPGWlbm0bo8fbDt5TvDgSOn4jLPR0vDRnrIV2VkRm2UxRHCVuV/28FtBGhEOKAHfY3t0EZtRHUyw+xx0Gc6JDYEz8wgzz3EHCI4PLP6I4tKnmXC4/hS2zsSMZXs/Rg7c6mQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:28 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:28 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 28 Dec 2026 23:25:07 +0900
Subject: [PATCH 5/5] gpu: nova-core: gsp: boost clocks when booting GSP-RM
 on FSP architectures
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-gb-clk-boost-v1-5-d420211c3024@nvidia.com>
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP301CA0069.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7d::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: f18397c7-9c61-4960-db0d-08df64ee6b73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: zqfS2FIzlfzRfRpKAHppHBrw5Y3yntCVZ9l5GE2/amLf4tsu7TxFRa1kIYnlbNPK922E2MsIxm5ypCCAFvksH0X6PqzNYGN6VH2C2FGIZjqmrpBziMr42kZJLGiDc4Det8Htv3/anLj0tRhI3bIMwXzkIrl4K8YCZJtHl3nGLLxTgnUr0l4mqHc+OU1f/t2l4VJBkcib+ES0cDDuIs0/3ue5od6SRnnngZLYocaeOXQ86n8AkjKXHBSAWjGi0+QfG3+Jlawy9XgUNXF4kpQNfBGp7NXMTWus+iDDDa9T49P+S8LOwzUU9xDkcpQpzSJyR7K5dW0juZx8BbIm8O344zopoHPJnTSKJqfYN6tC47sqhZ/bOgq2ZhRfh9KMOaCFD7P+OhslMGtadV1o99Yp3jt1IYIGJUUU26G/f1hoWqcsauKkgGYOHSiaAaHfZ6kKdTLMwecWFTztIMRxfl9eUU5vhVCk69/o+ld3/N7kDR1FuTTF7T+IeiC7pt+BWBuE/++v/XrfsnO/CB9fLLSrPxLCOv/BsRWhA2qt6v/Ww/VFFH3vdV1QdNTrIh2W98SLv5MuIgw576qnpWJS9g387SeLNB9XE2M/u2fPZv+BcdUuyAlNkVLUUtLm1vf/SJC/8HcylLR8mYxGSX/5ywRDiZXykJ2aB0yU20vO2R+wVMk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NkpVT2Q1WTZwcmVFWTYxRHBTcm1rSEtGKy9NZWJwd3JoV1VLcTB2OVdhRE8y?=
 =?utf-8?B?RFAzSHJLSEpkWFI0c1RQWkRlbk1QcldGbVViM3E0a0FPVmFZUmkzbmRmMDR4?=
 =?utf-8?B?Q0VqOHlMays3enBNNlZTS2hKbWR4Rm5GNFIzNS9kVm1tbkFEOU5YZjVrY2Q4?=
 =?utf-8?B?WXRJeXhsYUhSV3hFRHNSNytOZ1RlNFZ0SWQ3cm80ei8zSUhVNWVoNDN2VDF5?=
 =?utf-8?B?aFV1QUh5MFZQeVB5bmpEdlZLUTd6Q250RHdhTStQeGZrYzJRaFRLMFVhS3Ni?=
 =?utf-8?B?RmRnWlVOMHpVb0xGa1grY3QyNS94d3NIMERvL21xdXMxSGV4cW9aY1ZTTHA4?=
 =?utf-8?B?bFpUUmJZeU9ic2tRTThqUVpvckFpeHJJSUY0NFkwejVsekZqNXlXTlM1UDJG?=
 =?utf-8?B?TjczQm5rOXEzZCthRHZhV0xPbWhiRDZyeUhJTnVnQThCRkhNL0paRWFlbXBQ?=
 =?utf-8?B?TzdUQjY0NWwyRU5rWFREUytUWml1ek96ZVV4LzJCeXl1WXB5TGJlSURnMEZC?=
 =?utf-8?B?NlVGUXFXOUd3TjNNVjdyTjZ4WURhUDZjamdzTVc1Nm5pRHZjTnNRN202cVBT?=
 =?utf-8?B?Y25jcXIrV2FObDdVYUcydCtwRG5ERmNIVnR2VmExK0w1K1c1Y3c2clpabnRJ?=
 =?utf-8?B?R0lsdG94dmJqMXR3RWdncldLVXB4MmZnalZRWlNwSXVVTnBrdzM0am5PZHFO?=
 =?utf-8?B?RjFtVUt1ZVREazZlOU1HcGJaQndiVWtiVUt1b1lDc21TWk16UTRCY25obzdT?=
 =?utf-8?B?dXNCWjJJaHZoTUdicGl4NEZUT24xc05YMnFDMmJvT1BjOHYwOVlVTitTbnB6?=
 =?utf-8?B?Q1BlVGNzL29Td0VnRVdNRkxBM0p3cmNmOWJUZ2JGMjAvK3FwTlpodWliVGJW?=
 =?utf-8?B?M1VtY1RXSTliSFJBWFZVak5NN2VaL0pDQXNnU251RzFYZFY2Mjg5MFVGK2lG?=
 =?utf-8?B?WnpmbzZHNEpnNVk4amFjeGI5MlM5cHd0bGcwYkhTcHBpVG5ycDdzK1pMOWNW?=
 =?utf-8?B?OG8xWk5GWUluZjlXOFM0Z1lnTXNlUjRSOC9UN2pubkdCTVQ5ekEzMjdJSTZa?=
 =?utf-8?B?S0UvT3VBSHpUeUpTRWNxUDFmdVpVMFk1ODNHY2F4TmVkUjd3TlduMG1DN0Fm?=
 =?utf-8?B?Q05iYi8vanordHFSbTg1aUUxSGJiNHZLam1VeHJwc0dZeEpPMTh6NVUwZmE1?=
 =?utf-8?B?czAxOEdSRjhtU05iQmt4RVpZQ2tuQTVtbXF4WnNrdmMvY1YzWVBEYmMzNko0?=
 =?utf-8?B?WUxPRGxUTy83Wm9Ra3NIWlRaUURnTHVRRUZWM3B1Q29IS0VCeXdJZk9mRVNo?=
 =?utf-8?B?OXRaRDVmeUVKTmZxcnZZb3FRNGc3eHo0QUR2L0xYN1pHWmJWOGZCRjN3TVl4?=
 =?utf-8?B?dGg5aTJFSUtyWmdTOTkxOS95SU55WWwwWGtrZndPVUhzM003T1FybXR5R1l0?=
 =?utf-8?B?QVpZNVgrM2preHYrVE1HUXRiZVMxM1FCSVpvREN6a3ZQYmg3cnFucjlVZm1N?=
 =?utf-8?B?TUlYN0dCeVlybUZSVnRpN2x6SXFwUjhBUEx0SGIvTzJJek5vbW8vamJBY1Vm?=
 =?utf-8?B?NVdBQmFnTlJuSkdkR2xKRThEWkthME5FVWVzNHlLd0JqVnZsUlFVQzI0SWJm?=
 =?utf-8?B?cmpwYjFUL1BvVUdZcU5ySnhSK0kvZlZoWEhLL1EzSXpUSys3bk1XU0lwL2JO?=
 =?utf-8?B?eXFPODBPcXc3NVpreWVaaUczUVZLUFlNN1pLZWNGOXBGWGx6NVNiMkJqUXFq?=
 =?utf-8?B?NkEzb04wZlVYY3JoSzc3ZnF2RnpMcWthamRDTzRDdFdwM1JCZUhsUExjRW5S?=
 =?utf-8?B?RW1ud1VPOS9JM3pWdEo4Nlgvd3MrQ0Yrc0Q2VHg0OW9tR2duY1pMdXZTaHlz?=
 =?utf-8?B?dVVWb3BKT016NFptUGoveDVsWGtnNER0VFNvSDJtdFZ1L05GSGtRSTVKN2Zk?=
 =?utf-8?B?VXNMaGVuUDZiZEFycUZuTXNVbVdSZmdZNmI2Z0VheVRxMXdIbFkzSUc1VEVO?=
 =?utf-8?B?WnBFd3NocDFRRDZoeXgva1pPdEhwWGhIYTNMWklPbXdpOFAxUDBCZTdtcUJV?=
 =?utf-8?B?OUpEdC90aGhXbC9meVRjSlRBSHM5WWY0WE9TbHRLamFyNHE5TVg2c1Rwcmhk?=
 =?utf-8?B?WTN3ZmNtYkszRW03STVsZ0xZVWVHZnZBanNLYUNQdmpkeTZ0Y2JQZ1Z4ZG4r?=
 =?utf-8?B?a3k2ditkek53M2NoUHlOb3pka0tJaFFuU1h3UmlTNDk4aG84VzQ5WFg4MVBJ?=
 =?utf-8?B?NlZnbWZSaXRhVUZDUnVoanFZVXI1dFA4amJGU3pVSDNzNldIY0ZZWE8xNWpk?=
 =?utf-8?B?SVIvc29pVFd0TWdqUXI5akRBK0g4YTlHajArcERJaXpQUGpxdW9YNytXQmE5?=
 =?utf-8?Q?hY3qKdHy0SRqe8UQ0Z7kuhk065gHBs3IhsdrT71bo0/e4?=
X-MS-Exchange-AntiSpam-MessageData-1: 8U/DKQJK3HmJPQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f18397c7-9c61-4960-db0d-08df64ee6b73
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:27.8618 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GRQ6lUH47yYgQ4t4XXa2NjbbKgweMcOp0eIF+OllSr0nK1WsUwcZ5xYhNwPSOtWTMO8GZd/Lg7Y/0gDirNZXiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7085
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FSP supports a `ClockBoost` command that OpenRM sends prior to booting
GSP-RM. Follow OpenRM's boot sequence and send it on nova-core as well.

Clock boost also needs to be advertised in the `GSP_INIT` command, and
disabled upon unload, so cache the result of the query in a new member
of `Fsp`.

This reduces nova-core probe time from 1.55s to 1.1s on my GB202.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/fsp.rs             | 72 ++++++++++++++++++++++++++++++--
 drivers/gpu/nova-core/gsp/fw/commands.rs | 15 +++++++
 drivers/gpu/nova-core/gsp/hal/gh100.rs   | 19 +++++++--
 drivers/gpu/nova-core/mctp.rs            |  2 +
 4 files changed, 102 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index 9ad35e3b614c..d4232b695455 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -107,6 +107,21 @@ pub(crate) enum VgpuMode {
     Enabled,
 }
 
+/// Clock boost request state.
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+#[repr(u8)]
+pub(crate) enum ClockBoostState {
+    Disabled = 0x0,
+    Enabled = 0x1,
+}
+
+impl From<ClockBoostState> for u8 {
+    fn from(value: ClockBoostState) -> Self {
+        // CAST: `ClockBoostState` is backed by a `u8`.
+        value as u8
+    }
+}
+
 /// FSP command response payload (`NVDM_PAYLOAD_COMMAND_RESPONSE`).
 #[repr(C, packed)]
 #[derive(Clone, Copy, FromBytes, Immutable, KnownLayout)]
@@ -345,6 +360,28 @@ impl MessageToFsp for FspCapsQueryMessage {
     const NVDM_TYPE: NvdmType = NvdmType::CapsQuery;
 }
 
+/// FSP clock boost command message.
+#[repr(C, packed)]
+#[derive(Clone, Copy, IntoBytes, Immutable)]
+struct FspClockBoostMessage {
+    header: FspMessageHeader,
+    sub_message_id: u8,
+}
+
+impl FspClockBoostMessage {
+    /// Constructs a clock boost message for `subcmd`.
+    fn new(subcmd: ClockBoostState) -> Self {
+        Self {
+            header: FspMessageHeader::new(Self::NVDM_TYPE),
+            sub_message_id: subcmd.into(),
+        }
+    }
+}
+
+impl MessageToFsp for FspClockBoostMessage {
+    const NVDM_TYPE: NvdmType = NvdmType::ClockBoost;
+}
+
 /// Bundled arguments for FMC boot via FSP Chain of Trust.
 pub(crate) struct FmcBootArgs<'a> {
     chipset: Chipset,
@@ -391,6 +428,8 @@ pub(crate) struct Fsp<'a> {
     falcon: Falcon<'a, FspEngine>,
     fmc_fw: GspFmcFirmware<'a>,
     hal: &'static dyn hal::FspHal,
+    /// Whether the running FSP firmware supports clock boost during GSP boot.
+    clock_boost_supported: bool,
 }
 
 impl<'a> Fsp<'a> {
@@ -438,11 +477,19 @@ fn wait_secure_boot(
             dev_err!(dev, "FSP secure boot completion error: {:?}\n", e);
         })?;
 
-        Ok(Fsp {
+        let mut fsp = Fsp {
             falcon,
             fmc_fw,
             hal,
-        })
+            clock_boost_supported: false,
+        };
+
+        fsp.clock_boost_supported = fsp.query_cap(dev, NvdmType::ClockBoost)?;
+        if fsp.clock_boost_supported {
+            dev_dbg!(dev, "FSP supports clock boost\n");
+        }
+
+        Ok(fsp)
     }
 
     /// Sends a message to FSP and waits for the response.
@@ -529,7 +576,6 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>
     }
 
     /// Queries whether FSP supports `command` via `NVDM_TYPE_CAPS_QUERY`.
-    #[expect(unused)]
     fn query_cap(&mut self, dev: &device::Device, command: NvdmType) -> Result<bool> {
         if !self.hal.supports_caps_query() {
             return Ok(false);
@@ -549,6 +595,26 @@ fn query_cap(&mut self, dev: &device::Device, command: NvdmType) -> Result<bool>
         }
     }
 
+    /// Returns whether the FSP supports boosting clocks.
+    pub(crate) fn clock_boost_supported(&self) -> bool {
+        self.clock_boost_supported
+    }
+
+    /// Sends a clock boost sub-command to FSP if FSP advertised support for it.
+    pub(crate) fn send_clock_boost(
+        &mut self,
+        dev: &device::Device,
+        subcmd: ClockBoostState,
+    ) -> Result {
+        if !self.clock_boost_supported() {
+            return Ok(());
+        }
+
+        self.send_sync_fsp(dev, &FspClockBoostMessage::new(subcmd))?;
+        dev_dbg!(dev, "FSP clock boost: {:?}\n", subcmd);
+        Ok(())
+    }
+
     /// Reads the active vGPU mode from FSP using the PRC protocol.
     ///
     /// Queries FSP's Management Partition for the active vGPU mode knob value.
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 9226aa43a998..9135f8932527 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -17,6 +17,7 @@
 
 use crate::{
     driver::GpuBar,
+    fsp::Fsp,
     gsp::{
         commands::GspStaticInfo,
         nvkv::{
@@ -159,6 +160,14 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// GPU features advertised to GSP-RM in `GSP_INIT`.
+    struct FeatureFlags(u64) {
+        /// FSP supports clock boost during GSP boot.
+        4:4 clock_boost_supported => bool;
+    }
+}
+
 bitfield! {
     /// SR-IOV virtual function BAR capability flags.
     struct VfFlags(u64) {
@@ -220,6 +229,7 @@ pub(crate) struct GspInitRequest {
         host_arch: Key<HostArch, 0x0070, u32>,
         host_os_type: Key<u32, 0x0071>,
         host_page_size: Key<u32, 0x0078>,
+        feature_flags: Key<FeatureFlags, 0x1002, u64>,
         gpu_phys_addr: Key<u64, 0x1010>,
         gpu_phys_fb_addr: Key<u64, 0x1011>,
         gpu_phys_inst_addr: Key<u64, 0x1012>,
@@ -346,6 +356,11 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
             host_arch: HostArch::host().into(),
             host_os_type: Self::HOST_OS_TYPE_UNIX.into(),
             host_page_size: cv!(page::PAGE_SIZE => u32).into(),
+            feature_flags: FeatureFlags::zeroed()
+                .with_clock_boost_supported(
+                    ctx.fsp.as_deref().is_some_and(Fsp::clock_boost_supported),
+                )
+                .into(),
             gpu_phys_addr: dev
                 .resource_start(GpuBar::Bar0.resource_index(dev)?)?
                 .into(),
diff --git a/drivers/gpu/nova-core/gsp/hal/gh100.rs b/drivers/gpu/nova-core/gsp/hal/gh100.rs
index ef908649b3fd..df7ac8efedcf 100644
--- a/drivers/gpu/nova-core/gsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/gsp/hal/gh100.rs
@@ -18,7 +18,10 @@
     },
     fb::FbSizes,
     firmware::gsp::GspFirmware,
-    fsp::FmcBootArgs,
+    fsp::{
+        ClockBoostState,
+        FmcBootArgs, //
+    },
     gsp::{
         hal::{
             GspHal,
@@ -115,8 +118,9 @@ fn wait_for_gsp_lockdown_release(
 
 impl UnloadBundle for FspUnloadBundle {
     fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
+        let dev = ctx.dev();
         // GSP falcon does most of the work of resetting, so just wait for it to finish.
-        read_poll_timeout(
+        let halt = read_poll_timeout(
             || {
                 // GSP register reads are not meaningful until the PRIV target mask is released.
                 if !ctx.gsp_falcon.priv_target_mask_released() {
@@ -130,7 +134,15 @@ fn run(&self, ctx: &mut GspBootContext<'_, '_>) -> Result {
             Delta::from_secs(5),
         )
         .map(|_| ())
-        .inspect_err(|_| dev_err!(ctx.dev(), "GSP falcon failed to halt\n"))
+        .inspect_err(|_| dev_err!(dev, "GSP falcon failed to halt\n"));
+
+        // Undo the FSP request even if GSP failed to halt, preserving the first error.
+        let disable = ctx
+            .fsp
+            .as_mut()
+            .ok_or(ENODEV)
+            .and_then(|fsp| fsp.send_clock_boost(dev, ClockBoostState::Disabled));
+        halt.and(disable)
     }
 }
 
@@ -172,6 +184,7 @@ fn boot<'gpu>(
 
         let fsp = unload_guard.1.fsp.as_mut().ok_or(ENODEV)?;
 
+        fsp.send_clock_boost(dev, ClockBoostState::Enabled)?;
         fsp.boot_fmc(dev, &fb_sizes, &args)?;
 
         // Wait for GSP-FMC to release the GSP lockdown, indicating that `args` is not accessed
diff --git a/drivers/gpu/nova-core/mctp.rs b/drivers/gpu/nova-core/mctp.rs
index 6368ad0d8d1e..1db8013f3633 100644
--- a/drivers/gpu/nova-core/mctp.rs
+++ b/drivers/gpu/nova-core/mctp.rs
@@ -33,6 +33,8 @@ pub(crate) enum NvdmType with TryFrom<Bounded<u32, 8>> {
         FspResponse = 0x15,
         /// Query FSP support for an NVDM command.
         CapsQuery = 0x16,
+        /// Control clock boost during GSP boot.
+        ClockBoost = 0x20,
         /// RPC message to or from GSP-RM.
         RmRpc = 0x25,
         /// GMC (GPU Management Controller) API message to or from GSP-RM.

-- 
2.56.1

