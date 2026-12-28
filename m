Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63BE606A6B2
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vt2d4i5u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3534910EF0D;
	Mon, 28 Dec 2026 14:25:51 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B051610EF08
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJMcvlKhkFoSJ3wEkh0+eC3wvY+K6ZM1Q+bOrOTkbkBY8o9SpoNX0zObDC/BV3z7g2R6+1PdLaqUZKulrtKEYyW9Wt5luSOFq3hkdufcNzJ9IaToAVZCVPqt1JmDhVldeY7NW9tjRaStz+J7Kz68BcPSoOYteel4c1BGw05933OiTjzXVS5jC6mO/QvV58Duw8aqNFPMC238kRZWgANXn8F9cPQMdwKXT9e/zLU35Q9+AAg7ZkMqHrzDVyMB/tABvHMPe7S7nmed516BI3QyjBhqs7CbKvORXcwUbslerrD22x/k5YqIaSWRyfVWaxBsppBqkj/CIfzxck/sl8OVWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+CfBvH0lA0FpOi+x2qG0n0HAzSYMcpRdt0GbDyuLbwk=;
 b=IYafdb1uMH1IFcjMRIkTMKISX0s24ZVatc7WE9MUxl4uD6t9WlC2GEywQ6X6GwmHmumykZ6NcaB5br4EjWVpXX8QzrO2jxOyrNORsMJZ6d2a0khPG5EDZJDYpvXyLMZzlJIlWl6woGgsKGscj3Bwkf4N3Ki1I092m5R7xCKzFEg1PgUZs1o4GSGaHslTe8rFT2sfgHkRBn3pll0EhO7e481qWJdfueNMqCaW0hdknL+2Uik+l8MZoYRfxJauk9MVZqmdaRjyUSRYvnlmJmdvWTgO12nFvvoqhT6eLPaybX0NtxWDm/0UV3w87/VKSpR7FVF0MyRkNosYfsAIGSfMHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CfBvH0lA0FpOi+x2qG0n0HAzSYMcpRdt0GbDyuLbwk=;
 b=Vt2d4i5uz8nYEVOk+2mWLd0VMedYBjm6U8CPHovHDvAhtF5KmmI6BZ8vSccdbSp+Em6Foh0EVUvnBcm4IRlJcdmqL9hlK15C/FrOo+So0WSSC2pEGA+9ihYe2SK+J2PkgX/goBPKMJKgAAx9EQ+NJnFtUDMleLzFwFmkJuzk5cfWi9gs3b3raSdgJU6wBStFtS/MQ5yMYkyjRDrqxbDDEx2y7S9ls6/OiMUTM3JW5DMv3gQBC+ZVDLbSf+b0VeVY0ZTWBdqQaaC5n3uiorbruV5gd/9kkQeqaJ1ONdL63tAJk8f//iGuiElb9rlxMBYuEU3CHNA8de5I1DOHSSridQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:21 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:21 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 28 Dec 2026 23:25:05 +0900
Subject: [PATCH 3/5] gpu: nova-core: fsp: separate command status from
 transport errors
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-gb-clk-boost-v1-3-d420211c3024@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0020.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a942da8-bf9a-4dc8-a814-08df64ee67ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 79IPWjw1BgDgZk3mostbtDxFTq5xdOkim5oAFmSXdGCYGTMODs1bzJwz7ulFH4n0z0MwKvOZFollf2peX9RzgeRl20VDYQ/xgW+aaqoehMyiU7J3fnNFDCcPlg3cHxC2072TQqjlhQT4myXLAoaPdIMV5HTbqvHt0qn0tyc9iUpYdxwBLXHh7u0S5Tk64MhtrGyqhNsxuF3wZ6wcEeDWeg7XpDWemKv6cMBlSMYIaRhXT675AjnUG6LDC/4odoQmq3yRV85rX+V7/2tSuvnKQjWleQ8I9j7zjflDQl7VsrzgcO/bgsmUKvC/OORpMdIoeUIbF1eRfJtvAKtyR0rpJvnAQWSNzw5O6Q06qI4yv33P1gTPrJoqQsBz9pO8KGE34Is6ThuLevpuZsPmUCqvuOdz54MKWqWZwoKUntxtm+3h9TX8c4QZDqIASVI9AFwWuqh/B4g5CnUAfYOqr97QHZQZvgEsLDCYEOUN6vnpihCmcMu0YHRIb/7qCL4kC7o5yoIEh0uigFZoaif4uYjZPtk31Nu9pl6gaMZJILVa0BZeK0kEsmNR6lL76s3SIGLfX91oI044OORYmYpY8u5eBX+jFIy9U2toIlFPUFqioF/Yxbfh0M3znMHaQNP5+M+4RLvUyBK8o2/ugM2bks9ZjUerpbOOplRQaOO2DdzQH1k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MmZXbEFMRXZpRUpmajRvTUFya2lEMDhoajl5aDU4MWVFeE1aeXNwZklna1R1?=
 =?utf-8?B?cnRZb2hzcGthbmkyNjdjQVZKU29CU2hEdkh0cmloc1crSUllbEtVWlZ6N3cx?=
 =?utf-8?B?Y2w0RUhWTktWNE12WDl3enE3OE9tRmFCc2FkTVAzSEZjZnlrTkFxNFpHeU51?=
 =?utf-8?B?bHlqSDdDQXhVT21PaVBEVkg3RjVGOTlPNmlzc1l5azBtOW00VytMTmJTekdx?=
 =?utf-8?B?aUQ1VlJmOEkyaHZUVlA3cUZsdTNXTlpTSW40WmxGclJ3VVdWZG1JMzVRT2pa?=
 =?utf-8?B?V3E3cG1KZCtBeWkrZ0V0bC82eHkxTk5mR0V2Zm1jam8xaFl5YWNrREN5SGZq?=
 =?utf-8?B?NVBPa1g5b0JlNHBBNHFiTnpnU2hQb1UwUmMvZWNaUWV1aTlpckFMWjRrbzA1?=
 =?utf-8?B?TFFJMzcvTmRvYW5PSVg5ZDJySkZZWm1VSk42d1pCYUtOSjNXUVQ0d25BQ25j?=
 =?utf-8?B?RFFBSTVTdXVoaElHSGs4Q3JMampYSmUyTHR5QTE5REdGSklzOEk1eGhMZ3BF?=
 =?utf-8?B?aGZybGprdGFqcWVkczN1OTB4Q2w1bnJ6WkNPMTI4d1gvOUIrMVJ3MHU2VGVv?=
 =?utf-8?B?emZCZTBWWUxwUnh5S2doMVVGd1NZaUJPZVdPQ1RMOFNTUXNWL09leDFTSWR4?=
 =?utf-8?B?S0dNTGlNRXY2TmNEZWcvSFlqM212TzB4UmFmVUZHWkpaOS9kT3JqUXJSWlpV?=
 =?utf-8?B?S0k1RlRBbjBSbnEvVXNZREh5VXA5UDNURElOa05xdllxbkdtK1RHeSttUXhC?=
 =?utf-8?B?RXlnU0Uxc3NVbHo0ZWs4b2xFaHF1Rkc5QzE0VFBhM3kwVG9xZEI1MWF2c2o5?=
 =?utf-8?B?cWk0ancvUHdienFUYmdpOElYd2tQWWd5bmN3WXc4aGVVTlNCQTF1V1g5aGRB?=
 =?utf-8?B?WmhUMFhuVnd6amZqK0hJdVJEcjR2dDhTTGRNSWtBQ0NpbjlqUUVqczVnc2pW?=
 =?utf-8?B?OHpWTmlTR1lCWTdYN2pYRUpWVGhuemYrNTRKaGZRU25KRVZrcno4L1NwNEZz?=
 =?utf-8?B?ZndjY3d1ME5PRThhQlh3REpHRjZoaENWL1ZkT29JUE9KQS9tdEp4T0gyeFR3?=
 =?utf-8?B?bWRIRFU1ZjVFY0hRZ2x6ekZ5bmpBVDBkSlVXWkkvcnN1eENoSGNyUGhka1hl?=
 =?utf-8?B?cWFwc1cwWUpmUkZiUUwwbWFLRi80Z2Y3Q3ROUG5ZZ2tQSXd6UVM4RUZES1Y3?=
 =?utf-8?B?dHNHTUdzMExNTmFLQWhXdVBlZXJtMTRwVXpqdWFPK1VIZGR3M1JHQ1duRjFo?=
 =?utf-8?B?Y09ROGNTejh0T093VjRLeTlyWEh0L29IZWNBSHRHSFpqWmtCbVFJSUJJbm1M?=
 =?utf-8?B?NCtpYm5BamhtRFlBZWxvRXRuTm5kWFJBYXNMOTFzWmFsYWt6MlZOM2lQTWln?=
 =?utf-8?B?Wmd6ZVRpRlpiL3ZudFBIMStpSEdKdHlxL1BHWEtLbDVuSWdzdnJ5MlplZ1ZZ?=
 =?utf-8?B?R3RWTUFoU2VZQTByT3VMbEVVVU5LenZlbUp2bzZzbTdKVTJJeWJQV0JteFIx?=
 =?utf-8?B?ZVFDWmd2c25GUy8zYmpFK1lvdVVPQW53aE9uUk1YQ3RPY1F2a28xM2g5Rk9P?=
 =?utf-8?B?Skk1Um5CUVEwRTMrWmFMUEJqRUV2ODYvWEMvK3RxcTVDUHVZeUtQWkZXVExD?=
 =?utf-8?B?Q0Q0QlhzNm80ZU16SUFxcVVHcUJLdndtcjJuT2ZyVmNSZUVGS200VFZtSHVs?=
 =?utf-8?B?ZzlpeEMyVk9RSXk3b3RUZG10WXF4TXpNcUFvWk50Tm85M2JvS0NhaEk0cDVC?=
 =?utf-8?B?VFo1S0t0R2huLzVnaUUyQWkrREdES2M5ZWdCa3NxMWJ4Vk9WWW5EUGNvY2Rm?=
 =?utf-8?B?VUZWY2lUYWIwcFRyS3l1UFlhdlY4S3dWZmlGZEE4VTNSY1JWWWNYcmYxWmpu?=
 =?utf-8?B?ZGwrSVZKb0xOZ25TOHo1YytHVFpFRnF0NEU1OUhtdWF2S3htbGRUUW5mMTBY?=
 =?utf-8?B?a0JxZVVNTHRTR1dCWDJtV0EwYW5hNVIvQnZMaTE1bzdRd0FhVzBKV2RCR2pq?=
 =?utf-8?B?UGh2bFhBRHZmVmpCV0RTL2JLRGg3QTczcktpZXRsZzNEM1ZIczhvOXVVU1V1?=
 =?utf-8?B?anlRdVZkcnE3Nm9JM0x4NzFxK3dEcTF4WjE2ckV6cDVPQnk5a1ZnOTVWTWhC?=
 =?utf-8?B?Zkp6ZXQyUmRlaVJRdE9jQlNXVDArb0hOb2RwRmhuMFFiMm1mZGlRN1hrRFY1?=
 =?utf-8?B?V0cyUFdlQXU0UTJyVVdPK2JxZnNpSzRDRVE3VVlWVUFOZUpkWlhSVVJoRndC?=
 =?utf-8?B?SEd6b2I3RHZaUFB4Q0pTbEp3QXJaeVdranJ2TFZMRUl1cW8vTXd6WGEwYUsz?=
 =?utf-8?B?MFJnS3BzeVBNSDR3MllrQmQxYnZYbFFnaGNmaEpNU2ZaK09pcDAvNE14ZTQv?=
 =?utf-8?Q?7kaCfrnY5O82e2BF0fQyun8qg/uHhvjsmE1ZPCjr0icYv?=
X-MS-Exchange-AntiSpam-MessageData-1: 5AvzDzEoyzhTvA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a942da8-bf9a-4dc8-a814-08df64ee67ca
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:21.7276 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J780BNkMeZTEBviRaYroHcB4yLXvXxkY8QJiofqMFoV5dCP8PUwY8Ba5WqV2fDmj0gZipSTlMJ3ohwr1LDNIYA==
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

An FSP command error code can be a valid reply from firmware to indicate
e.g. that a given feature is not available. These are not necessarily
fatal, so the caller needs to distinguish them from a malformed reply or
a transport failure.

Return the firmware status separately from the exchange result, as the
GMC command path does.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/fsp.rs | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index 44cac2013ad3..ecc45cffb3de 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -424,8 +424,14 @@ fn wait_secure_boot(
     }
 
     /// Sends a message to FSP and waits for the response.
-    /// Returns the full response buffer on success.
-    fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>>
+    ///
+    /// The inner `Result` provides the full response buffer, or the FSP error code.
+    /// The outer `Result` reports transport errors and malformed responses.
+    fn send_sync_fsp_status<M>(
+        &mut self,
+        dev: &device::Device,
+        msg: &M,
+    ) -> Result<Result<KVec<u8>, u32>>
     where
         M: MessageToFsp,
     {
@@ -475,16 +481,29 @@ fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>
         }
 
         if error_code != 0 {
+            return Ok(Err(error_code));
+        }
+
+        Ok(Ok(response_buf))
+    }
+
+    /// Sends a message to FSP and waits for the response.
+    ///
+    /// Returns the full response buffer on success. Transport errors are logged and folded into
+    /// `EIO`.
+    fn send_sync_fsp<M>(&mut self, dev: &device::Device, msg: &M) -> Result<KVec<u8>>
+    where
+        M: MessageToFsp,
+    {
+        self.send_sync_fsp_status(dev, msg)?.map_err(|error_code| {
             dev_err!(
                 dev,
                 "NVDM command {:?} failed with error {:#x}\n",
                 M::NVDM_TYPE,
                 error_code
             );
-            return Err(EIO);
-        }
-
-        Ok(response_buf)
+            EIO
+        })
     }
 
     /// Reads the active vGPU mode from FSP using the PRC protocol.

-- 
2.56.1

