Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AFF606A6A3
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eEVq+0kL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9140910ED93;
	Mon, 30 Nov 2026 08:43:04 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2099F10ED99
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:42:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iP5CGk90RUJC90iSUXRjxs/OEzV4Wzmt84uTLMoFNub1sDPSRez2h7+PPIujNFuPKfj0P/2CGtNBJpSGnoyLUrMAnISJcW1uSGXVPk3W0CepeKiEfx/D1OYDmX6Cpmj1yhZOGtqYQ0W45pzcZdDGFuw7OjIReq9DJjsTM4P1xBTHujvyJzfuC20SQPPxXVp17sWaMdtddrDLaiH4Wuj8jhQqdPc6qU4TiAhBt44WbEyxqRC3bZpYm323jCPp/kCbsuM2PSxtm8Fd7f8Yx4R583LBUz9nNCcTIsVKOjaX3jqXt7/LMVE1BAOTokQwR/hF8n1dsA7tMYgl65YSl79qyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6MUP3d4ejoov+V563PAZIpLaBAzbBoAE2YaVbJCEgeI=;
 b=I4K1noP6YXuOMxMTRFAWha3ALsIw6++cPK5CPVInIQ4D+bdUx4pBnkP6XwoxWsONdMWY6QRkdeFsriBOFdYozbC04TRRtQLzZE+W+FyuPUyWIOcrgv4aQAZ35gcuOOV4X43HmIfHralML0Yc9qTWSz9EKHVOgjZfgcgpo9Jg+mIXd9DSC3FNI874MFAYVaP0ou4sAIAHadQHd3WM0XsXTLA+9FgSoT10H9OErZOWKt5EkgWV5YdpfgLB/7lGFGsc1VAEOyZsgEuJEDc53N8DkEg2VdW0LuX8BZ6ET43HS37BCmrLCm3iOZqrIwuRTldnWZ2iIFnCIHK5WoqINBURZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6MUP3d4ejoov+V563PAZIpLaBAzbBoAE2YaVbJCEgeI=;
 b=eEVq+0kLw352kro3GAdnA1iu4ThhmR4cLfcuRNZhf5Bv7yImwFCdYJikXMztr9Cbnv/YYniSCYK4sRQhfTGkoqanzA0F0eTS2JuN92XjbvM7BfFfHS4pPYl7p/5KxrNYFeOv8JE62ihU6fvppibhlJOP8rKkQgrRwl904dNstUq1Qm+T4jSSp/SSeD23IpG4j5+718B+cU+wpJBmwIrApblJCJdnsGSB8P3EEFWE1cGunxyDRVzEeDDR/pJAHQDiDems3Ly5R4LLWTtzY2Sun8guiB8ydcRBmG2syWe+CdpqvEyhnKZwte6mmeD3IlvGAOjyjxIgYlbvIG+ny3b2dQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:42 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:41 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:29 +0900
Subject: [PATCH v3 03/11] gpu: nova-core: gsp: return the static GPU
 configuration from boot
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-3-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0107.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:380::7) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 138dba9d-676c-45cb-897c-08df4ebde58a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 0fjYrY6gQ/7DtL4YoYcNdUhqwINTh1I3SW0HCQqCjssaijU+vLYHVq17QWSddxL5l/xbC/4ZJcKXxISOOy9xDdPDTxfFw+Ux80Lbgm0HUeiiI9095AHDBaimDbhR03VPjzjaGJ3wO9zYNEpb1dQyq7xFRN2772S20C+w6rbQHrg8iNojvUR++6Mo4D3RLPRV/wJaxMVsgNaE0/7bD6NhKvINXwD57aConF9+g7G9/aqNcKOojNY7oXeuwPGS5OVugghExXXWaZysl6l187eK+7oHCnqq9Aih+zlJZkspnF5mwd36ncWcWQrPJl//fSWyNuasVE5w0VuOJUiCWyGfcfCOnUAF8qHfyL9AnevzO2l3Hyht7Ee6XVD22WfiQ0flWadHUMfbfLFMee9dVtJiqBvZ0LCFJ5sskMV9FXXRl+VMx2Knlos7d8eVReXTFqg1UN/Xn/iMiS1w0XStxWl9imFaI4T9hk3kiYIXVR3p+oy6lDtgqJ4rOInnL5xA9wTRYb6bb1CG8U92AKKd3m6UEeytmJoWILglT4qkpFr7mVX4myv7H/s1sxmongenvtwBijqwlRbXFsJYmbZTYzIJ/uGLGkI927FAi6euA5lZfCai7GH1BQOsU0B0Tvl8/V6WZrywAGlKvIJ/yz9QkN1Jj1wpHQyvK3VYCRLhKbU6O5M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZUZ3VG91eEdZazZUemxZd3V3Tk53UFlnaGFNbGJHWWRPTTMrZ3FYdTUyTk9n?=
 =?utf-8?B?NWxGalJlUGtzVkJjN0s0dFp2YXdxY2hRMmZWYWdWam93aHBqOUp0d2c3L2dD?=
 =?utf-8?B?RHJQRFo4eDZaQ0lYazRzQ0ZMY0c2UC9pYmJVSGx1UnF1bUhpTzlGZTA4QmpH?=
 =?utf-8?B?TWM0YU8wNkZ4YlduMkpmeXQ5SjAzQVdqcjFFeU9zNkRpVEZHTXZwUmpQZlAx?=
 =?utf-8?B?NEpIUm1sYnN1d2N6NXJiQkZ0TGtDUEREMjl4UjBtVEwwSUdUaUZsWWdTOCtw?=
 =?utf-8?B?YVRwdFFML3Z2djU1SUtOWmpiSEx5clZheWtiVis3bTZKQTlhcDFXMjJZZ1B6?=
 =?utf-8?B?QkcxWGNBUWZGTHBtMmpuLzJhRDRncWZRNVNHR2NsajJkeUdOVDg1cnp3VVdQ?=
 =?utf-8?B?RGFPdXd6bTlKaVQxbWtwNEFYT1NUdTRId3Z5eXIySU5xMk5qVzJ0cWpaZ0dG?=
 =?utf-8?B?VFpHVE5yNVVtdTVpVFhGT2t4SER5UHZ3eXZ6REhmWnpIQnJmSkdBUEFHeFNa?=
 =?utf-8?B?RE9NZHZFVGJyUnRqN253ZjAweTV0UXFmSHdxYktsSWZabHpnbFk1S3dFMGlr?=
 =?utf-8?B?aGpOa1lHemxqVUtFWUJWVTM4cEpJaXNVeHJoSC96WjRCM0gwaUFWejRDTWJW?=
 =?utf-8?B?UjRKd1I1TlQ2VjJwSjJXbTFUcVMyVmo1NytuWnZROGlTVWdzUW5ySGZkYnAw?=
 =?utf-8?B?NjYvZmQzVDBXV1NWOXhiRVpTM2x1N0RiVE81b2xFZGl1ZG8vZ2RxcFFScytu?=
 =?utf-8?B?N1RzbnhLTFZGSXp4S1NVL28rS2NqNms5MnJqaUdJRnRUVWlZWXd4Qm5GY2tT?=
 =?utf-8?B?Y0hPdU5TS3MzS1V5dktOUWFRWWVtSWxTT3p4NEkySGtUM2xZd2hhZ2ZHUlN6?=
 =?utf-8?B?OURIQm05QmtvL2EwYzFJV3FCSEx2UkxvTmFMVjhHK20yWmFKN3RBRmVQTnU5?=
 =?utf-8?B?dGlBYWZ6Q0pxTkZpK29YVlhXalFkMmxpNmVKNjhqYnNLYVRBUEJHV1RLNnN4?=
 =?utf-8?B?TC93a0RBcThuSUpSbk5UdmNzR1d1cVh6RXBLd3RTL01PelplWXJXUmdoeDJ1?=
 =?utf-8?B?RzAvUk9vUElYdU9ndzJVbEZSdGo2cHlqOHg2S0ZGenNHOVM5RWxyLytMVGFp?=
 =?utf-8?B?d2dwVGNpa2UyekxnZGk1VjdrUTFCRStWb2N3Y0gzTE5jc1dTY2FGMkptc1lu?=
 =?utf-8?B?d29VKzM1T004dEd5NWRNK3F4a2lhMzFCSkJVMkI0WVdEb0M1M096aGdDai9V?=
 =?utf-8?B?VWhnWUZrajI1U1ZkQXk4aDRKbnYySE13Y1J3NEZvRWNmL2VobHJCNDZKNHFw?=
 =?utf-8?B?YTVvSWxYZllkbGJ3aFBqNkxaMFVISTh4YUtWWEsrWXlGUE1VUzRTMGVHZlJO?=
 =?utf-8?B?bE13aGQ0TTZCWUU5d3gwdUtqNFdLZUVTRVpCamw4MER0QXBQMWMrMmNvMVZW?=
 =?utf-8?B?VGhpSU5wK2FTTTI1bFRLaktUNVlsczRTcDJ1MXpUbmFlQjR6emFFSWJITEtr?=
 =?utf-8?B?b3pyRSs5WVh6UTg5bEYxd0xuUW01Tzl6aVRKbUN5cTNNWjB0VHJCZkZJQ3Vo?=
 =?utf-8?B?ektEQXZuMmhFNU0rbzBDMVBGY3JIbmtvdmJwbEU0RzRuRXB6bTFpdVg0elNq?=
 =?utf-8?B?dm1CWHBZeE14dXluOVJLcWoySjkvaEd1Z3ZrZTdnZFZieWtFQkgrUGEzNkFD?=
 =?utf-8?B?cWZVUXhEMXE0RmpITEFLeldSNStLU1lWY0lmemc5SDMrdmhoVHZEdnQ3cDJO?=
 =?utf-8?B?bCtTN0w4d3RzMHhVL0ZTaWl1cUVlRXgycnppRXFXd2RsSjMyQWxYbEJ6WnJS?=
 =?utf-8?B?Wm1pR1RoNFBPaUZ0QWJ1cWhSSGpKYWVYcURyVGJKL0dvZ2VTMDYyUU1KT3c4?=
 =?utf-8?B?ZUNjNXJRVjF3bGFxZWtxTEo2MlhTZjZnU2ZzZk5PaGJ3SU1NQld5bllYUG1U?=
 =?utf-8?B?amtiTmwxTVdmSVJZdEU0cURiNjMrSGllY253Mk1CeHNBNytZRzhRbDNpZHlL?=
 =?utf-8?B?bmJ3L3g3TThWN3VSSllqQVU0Mlk1M1FhNTdWNk9uVUlNVDdFVTNoTm1EbTZW?=
 =?utf-8?B?WW1MTGJEcDJRMTczZlpJcm9Fb2xCRHR5V3JGdDhxNWRBY0Y0bWpoZW5GVzhJ?=
 =?utf-8?B?bVZwU3l3VU5UR1JOcFJ3eDRNdXduRmoxWGFvWVdZSHpHWFMwQVkyNWh3ODRO?=
 =?utf-8?B?R0d4bm05bWlIV0xrSTM5SE03NFZQTmxqdXFWZkY3RmhEbDgwcWFISENUOWF5?=
 =?utf-8?B?K0xaVXczdlNRRDk2TFE0Q2pBSURKZ2t1UXdzMXFLMlZpbmZWdnBMclRlZlEy?=
 =?utf-8?B?ZzdvQ0w4d3BHSUhDWncxaDkvM3RNY0VKVklHcTJqKy9DOTRTK3lhbmJJRFFk?=
 =?utf-8?Q?9TjZ3V9bI3YzPdYoBoK+tcXLff7AlgSZxsLw3cfoR1Pkr?=
X-MS-Exchange-AntiSpam-MessageData-1: qTcBvZqXgUqxNw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 138dba9d-676c-45cb-897c-08df4ebde58a
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:41.8134 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tat+MYwGbpO/iqfS2KBwWNya8mlwKWgiND5F5/rkKTp7Ki8fKR2tx4hMkVdk0QVeATqR/ems7C5aOgY1/2yILA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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

From: John Hubbard <jhubbard@nvidia.com>

With the r000 firmware, GSP-RM reports the static GPU configuration in
its reply to the GSP_INIT command that ends the boot, so the boot
sequence holds the configuration when it returns.

Nova-core fetches the configuration with an RPC command after the boot,
once the interrupt handler is registered. On r000, the boot sequence
would have to keep the GSP_INIT reply for that later step to read.

Return the configuration from the boot sequence, together with the
unload bundle, and send the RPC command at the end of the boot sequence
instead.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/api.rs      |  2 +-
 drivers/gpu/nova-core/gpu.rs      | 36 +++++++++++++++++++-----------------
 drivers/gpu/nova-core/gsp.rs      | 13 ++++++++-----
 drivers/gpu/nova-core/gsp/boot.rs | 15 +++++++++++----
 4 files changed, 39 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/nova-core/api.rs b/drivers/gpu/nova-core/api.rs
index f800ba6c4183..a665eabc44c2 100644
--- a/drivers/gpu/nova-core/api.rs
+++ b/drivers/gpu/nova-core/api.rs
@@ -41,7 +41,7 @@ pub fn of(adev: &auxiliary::Device<Bound>) -> Result<NovaCoreApiHandle<'_>> {
 
     /// Returns the GPU [`GspStaticInfo`].
     pub fn gsp_static_info(&self) -> &GspStaticInfo {
-        &self.gpu.gsp_static_info
+        self.gpu.gsp_static_info()
     }
 
     /// Returns the GPU [`Spec`].
diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 590d81f4e479..e4db5ce47316 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -32,7 +32,6 @@
     gsp::{
         self,
         cmdq::Cmdq,
-        commands::GspStaticInfo,
         Gsp,
         GspBootContext, //
     },
@@ -341,8 +340,8 @@ struct GspResources<'gpu> {
     /// GSP runtime data.
     #[pin]
     gsp: Gsp<'gpu>,
-    /// GSP unload firmware bundle, if any.
-    unload_bundle: Option<gsp::UnloadBundle<'gpu>>,
+    /// The static GPU configuration and the unload bundle that the boot sequence returned.
+    boot_result: gsp::BootResult<'gpu>,
 }
 
 /// The GSP event handler's registration and the enable of its subtree at `TOP`.
@@ -393,8 +392,6 @@ pub(crate) struct Gpu<'gpu> {
     #[pin]
     #[uses('tree)]
     _gsp_subtree: GspSubtree<'gsp_resources>,
-    /// Static GPU information as provided by the GSP.
-    pub(crate) gsp_static_info: GspStaticInfo,
     /// GPU memory manager owning memory management resources.
     ///
     /// Must be kept declared *before* `gsp_resources`, so that its components are dropped while
@@ -425,7 +422,7 @@ fn drop(self: Pin<&mut Self>) {
         let this = self.project();
         let device = *this.device;
         let bar = *this.bar;
-        let bundle = this.unload_bundle.take();
+        let bundle = this.boot_result.unload_bundle.take();
 
         let _ = this
             .gsp
@@ -505,7 +502,7 @@ pub(crate) fn new<'a>(
                 // This member must be initialized last, so the `UnloadBundle` can never be dropped
                 // from outside of the constructed `GspResources`, ensuring that the unload sequence
                 // is properly run in case of failure.
-                unload_bundle: gsp.boot(GspBootContext {
+                boot_result: gsp.boot(GspBootContext {
                     pdev,
                     bar,
                     chipset: spec.chipset,
@@ -537,9 +534,9 @@ pub(crate) fn new<'a>(
                 gsp_resources.gsp.cmdq.drain()?;
             },
 
-            gsp_static_info: {
+            _: {
                 // Obtain and display basic GPU information.
-                let info = gsp_resources.gsp.get_static_info()?;
+                let info = &gsp_resources.boot_result.static_info;
                 match info.gpu_name() {
                     Ok(name) => dev_info!(dev, "GPU name: {}\n", name),
                     Err(e) => dev_warn!(dev, "GPU name unavailable: {:?}\n", e),
@@ -557,13 +554,12 @@ pub(crate) fn new<'a>(
                         info.vram_size() / u64::SZ_1M
                     );
                 }
-
-                info
             },
 
             // Create GPU memory manager owning memory management resources.
             mm: {
-                let usable_vram = gsp_static_info.usable_fb_regions.first().ok_or(ENODEV)?;
+                let info = &gsp_resources.boot_result.static_info;
+                let usable_vram = info.usable_fb_regions.first().ok_or(ENODEV)?;
                 let buddy_params = GpuBuddyParams {
                     base_offset: usable_vram.start,
                     size: usable_vram.end - usable_vram.start,
@@ -574,13 +570,14 @@ pub(crate) fn new<'a>(
                     bar,
                     gsp_resources.spec.chipset,
                     buddy_params,
-                    VramAddress::from_raw(gsp_static_info.total_fb_end),
+                    VramAddress::from_raw(info.total_fb_end),
                 )?
             },
 
             // Create BAR1 user interface for CPU access to GPU virtual memory.
             bar_user <- {
-                let pdb_addr = VramAddress::from_raw(gsp_static_info.bar1_pde_base);
+                let info = &gsp_resources.boot_result.static_info;
+                let pdb_addr = VramAddress::from_raw(info.bar1_pde_base);
                 let bar1_idx = crate::driver::bar1_resource_index(pdev)?;
                 let bar1_size = pdev.resource_len(bar1_idx)?;
 
@@ -594,6 +591,11 @@ pub(crate) fn new<'a>(
         })
     }
 
+    /// Returns the static GPU configuration that GSP-RM reported at boot.
+    pub(crate) fn gsp_static_info(&self) -> &gsp::commands::GspStaticInfo {
+        &self.gsp_resources.boot_result.static_info
+    }
+
     /// Waits for GFW, the GPU's boot firmware, to report completion.
     ///
     /// The driver must not program the GPU before then.
@@ -616,14 +618,14 @@ pub(crate) fn wait_gfw_boot_completion(
     pub(crate) fn run_selftests(self: Pin<&mut Self>, pdev: &pci::Device<device::Bound>) {
         let this = self.project();
         let dev = pdev.as_ref();
-        let regions = &this.gsp_static_info.usable_fb_regions;
+        let info = &this.gsp_resources.boot_result.static_info;
 
         if let Err(err) = crate::mm::selftest::run(
             dev,
             this.mm,
-            regions,
+            &info.usable_fb_regions,
             &this.bar_user,
-            this.gsp_static_info.bar1_pde_base,
+            info.bar1_pde_base,
             this.spec.chipset,
         ) {
             dev_err!(dev, "self-tests failed: {:?}\n", err);
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 398d6525b133..bf0028e52e3c 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -157,12 +157,15 @@ pub(crate) fn new(
             }))
         })
     }
-
-    /// Query the GSP for the static GPU information.
-    pub(crate) fn get_static_info(&self) -> Result<commands::GspStaticInfo> {
-        self.cmdq.send_rpc_command(commands::rpc::GetGspStaticInfo)
-    }
 }
 
 /// Opaque bundle required to unload the GSP. Created by [`Gsp::boot`], consumed by [`Gsp::unload`].
 pub(crate) struct UnloadBundle<'a>(KBox<dyn hal::UnloadBundle + 'a>);
+
+/// The output of [`Gsp::boot`]: the static GPU configuration and the unload bundle.
+pub(crate) struct BootResult<'a> {
+    /// The unload bundle for [`Gsp::unload`], if one could be built.
+    pub(crate) unload_bundle: Option<UnloadBundle<'a>>,
+    /// The static GPU configuration as reported by GSP-RM.
+    pub(crate) static_info: commands::GspStaticInfo,
+}
diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 9d5da5b165ac..a45f2b21a2ab 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -27,12 +27,12 @@ impl<'gsp> super::Gsp<'gsp> {
     /// user-space, patching them with signatures, and building firmware-specific intricate data
     /// structures that the GSP will use at runtime.
     ///
-    /// Upon return, the GSP is up and running, and its unload bundle (to be given as argument to
-    /// [`Self::unload`]) returned.
+    /// Returns, with the GSP running, the static configuration that GSP-RM reported and the
+    /// unload bundle for [`Self::unload`].
     pub(crate) fn boot(
         self: Pin<&mut Self>,
         mut ctx: super::GspBootContext<'_, 'gsp>,
-    ) -> Result<Option<super::UnloadBundle<'gsp>>> {
+    ) -> Result<super::BootResult<'gsp>> {
         let pdev = ctx.pdev;
         let chipset = ctx.chipset;
         let gsp_falcon = ctx.gsp_falcon;
@@ -84,7 +84,14 @@ pub(crate) fn boot(
         // Wait until GSP is fully initialized.
         commands::rpc::wait_gsp_init_done(&self.cmdq)?;
 
-        Ok(unload_guard.dismiss().1)
+        let static_info = self
+            .cmdq
+            .send_rpc_command(commands::rpc::GetGspStaticInfo)?;
+
+        Ok(super::BootResult {
+            unload_bundle: unload_guard.dismiss().1,
+            static_info,
+        })
     }
 
     /// Shut down the GSP and wait until it is offline.

-- 
2.56.1

