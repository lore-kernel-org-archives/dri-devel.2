Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF40606A692
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cstFHKdP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1501112DF0;
	Thu, 17 Dec 2026 08:35:15 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F407112DF7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MqbAtqVP3VNyVNYCzmA2W8A/78Dm5+iM4i2JZyaEjUgX4uZK3if+8HuZc06fo7rlnsvFZ/+Ce8AM8zQ56tnQebQr2Mw7V6YUSR6K7Wv6wuD813Uw/7+cfpRlmvnQCMP9o2Dt9WmBreGw4xTj73OYSdZUpec2XKY8cqAuKBefVcE5t1ORXQUdM0paXljJYTQMWOkxT9rtrpoQDoQctzf+Y4On1SPpWxPU+x2pbP9wzkxlONa4UEak0HmwY257vhtZnspugyH4J4JlKuUC+q0Tlm/uf17w74MTDtfFrmH9Lc0UW27iSXC48ZFUurF9rppdbwR706ZBuNSHckvuydWHIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESF+SfpInISImZnfs+ENo71UNgjo0+hTgKSj8FuN3fo=;
 b=BvUit3p4KoWUwfSRZv065hMkDsYloRAsfxw46pY1VFw2Kk2HgQVhgiy/SBZJm7r/+gtbCT3NpDpzpTp6k4LQmdKoapn0sSjMg/Lyq1yUnTt3j4F0J9nayFMnfZ8v1TjBPEJZieVtF8gXJ0gTZVvwIMfirWOENx+ZIKQdKo2o0mx50AhUBvk86NBuD4yoKx87JBXdeqL8eUY4+VaukW2PSJeF8Kowz4OeLmJbUyBylgisZC38dRrJu3Mnos3XPWpPYhQhkIuO3BQYEiV36oj8bxy6r2AVWOkMD8/5PUY1xfIlu7gUefa4BzR6GnKPUD/8+PN808QGcZeG3HS8ufZ+BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ESF+SfpInISImZnfs+ENo71UNgjo0+hTgKSj8FuN3fo=;
 b=cstFHKdPf8b238W9c5hNvD0iKnxmmVw+lYDW/ME/maEkOAqhAWodJsVyG1SUrExJngY2d8LRQobBaAzP/tA1uZjQ0O6AAymgvT/W1y1KGi/+04LrH77eZuMFLwZpa5XERkMOpH+Ndj0FMHpkvIHc6PVQfwqRAYIzI8zjj1xcdEiu1vQyMBSrbglbN2joqmfCx92bdGZT8XkxqmfEV0GnG5saJISSL8NZMHUOnNOy+nfNluzM92c6Pemu7fAlraMRT54inzppTqcVjkIa6lPi22nglr1bA2wcie1eA9rPhtMsKXxB9kUByoQq5O5kXUP+C51C69QRjBTP1VzF8e7mYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:01 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:01 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:34 +0900
Subject: [PATCH v4 08/18] gpu: nova-core: gsp: add the GSP_SUSPEND request
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-8-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0181.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:382::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: b90e9be8-19bc-47da-00c5-08df5c18a3d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|5023799004|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8QGtcul/PhpXxRud7muWZLPmUHrwWgHcWrNspAVgaTtlZ+udnis8en/pxBkhvRkHo92iLGAD4wFIizte0gUQArreXI9WMDbbYK3YvGA/J/1IummrTZ4PmlNuFh8CRRWqv194AL8ABLu7N1ms3fAFas5U2+60q2K2T7nP8QQefNsAm3rIfBKFe2f6Kn6ZCeCVVT5ylQpw4q/ACxy5jzNEAYwn3hPXEdZZM0bEiss2+xXamxx1rU+sMyl8sE8oXlSMK9dVmfZrCK7Y2cFP6nPXvbG88isTypEm+o9TUveTyxvYCQngY5Lx1NDy/i+kvaKRVX0zQ/QPrXV/s6+WY12oggNcN0dLZxpEN+U51/+5DjUjqFgsUfW7lvGE4Tl8OgO3lSPU2WAEBepYnJaN25wcVKgkrNQsfjQQxToJjuirn29ClspakTH87XylJkFjt2JRpT4nKGLS0Ml6kZNg+vBKLl9Cf2ej5alU2CTov05xatg1WLHG181qasfdia9viR8GFkHixE4MglA0n2DrSkFAF3NypreGIEJ+WZ0Z1FNyH+u29cvR/MTikqMFYQ3VQ331lmZH/JxIN5Eh4mn3+yhE+kv3oqCBTbsy+ZyfnRRJqO0qiRSp0ccWs7om4YpwyOkZ8fFqpNxcv0sjoC0uPI3Oe+8a0n5jmNDiNoV1JexK89ukTtHWmEmgWgpfdFeZtas+6cGRI1pGMUYo1RxO6/C9Vw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NnltYWlGWmUwTjdsbEdQRnlLYXAvS1BoZXgvaTV1MkFHVVZoVUlDQnIxaVda?=
 =?utf-8?B?ZmtEZ01lK3dncitWbFZyWjhVZ1JkSlBPaThDcUF6aVFOUjZrSXRpVitNU3ZE?=
 =?utf-8?B?TndhWmIrLzJVK0N2enVmOW5YZDFtZ0dneTdmNkFvUHJkcnYranhsRldwMEtF?=
 =?utf-8?B?SHJwZFZBUFpvd1VEdHRIRjM5cVhlcXFKN2xVajhxM0pOMG9zaGN4bDEzOHlv?=
 =?utf-8?B?cmJCeHdyUzBiU0N0SVNqWm94c1ZhTlIyMVJaU05tbHUxWFdWS3A0VEs0R1FP?=
 =?utf-8?B?b2xCOWdsT2NzMGNjY1pQQUtOQXUxeDRickR4QnJDY3VFbFRQWGxoVTg2SkNZ?=
 =?utf-8?B?OURvZVVXR0tnTGtQQW1keUw1a3BEVDc0NkUwZUFuOHFUSTZiNVRtc1EzY3hx?=
 =?utf-8?B?MC9LNHpjMXZNbEZPb0YxT1VuWEJybG53L245N0pZb2RaenozVHY5YVZXOG9Z?=
 =?utf-8?B?NTJ5enVxclcySXU5bDdwekFueVorYkZ2QUdCMFBRLytEVmM2MjZ4YStzMDQ4?=
 =?utf-8?B?VWR2MFBJcVpCUXdMWFZxNVpyZlp4MzJVNGMrUExvYjA0STdhMm8vSDFpNlhV?=
 =?utf-8?B?bW9mcWZnczROalFCT3hQYTBGa2FVU3RIaGNHelVIc2QzVi9sUjZwSGNabFFr?=
 =?utf-8?B?MkJ5MGlPSG5Bam1leGlJcWlzNlRWNjlRK3dabVZndVNXM2VyU2RqNUQ1ZTJE?=
 =?utf-8?B?ckpoQmVYblNTbXltT29lT3V0R2RBMTB2bXREZTBIRmFQK0ZIaCttcmFtWEYx?=
 =?utf-8?B?MFdmeWU4SUZsQ2Q1VGJ3THo5eFFpeFg5RnkrQ3kyS3AwL3kyU2JIck9NT2dT?=
 =?utf-8?B?dk5Wa0w2Yjl6MFE4TEJsRTRWZlVtSXBmR3p0cDgxbis3NG5Da1JOMHlkKzd6?=
 =?utf-8?B?aDYvY2NKZnVnRXR2amFDL29STC9QcWVyam1oRy9FbUZZeit3OFdMSHJLa0dW?=
 =?utf-8?B?N0tlYi9TdXBLWTB4UldDYXd1OEFRZFRBU1JLOHZSeUlSMkRBWEFrOGVzRStq?=
 =?utf-8?B?aEhWQ0VneTBtcVJKTlJTaGlERXBFQmFtL0w5MVZPSW5lNjNkWnBlODcwUk9a?=
 =?utf-8?B?WVlTOXJSaEhKODNmNis0MEg0bU9JM2g2R043OGpzWHE2VElZd1ZLQ1pxVnB1?=
 =?utf-8?B?YnBjcE1oU1JVb1VGWFRQMjRRWlVtSENkcmlsZ1d5N3RUYXJJVmV1cW4zUVNq?=
 =?utf-8?B?Qnovd1FoSG1MaDRsNFJmbFM2WGN2WmFCMzcvNVlzUzltRmRhR0FXWlJIaHNo?=
 =?utf-8?B?VEpGUVVMTkM4Vk1ydExwRWs1cU14TXFZODBIN00raGplOHJpY29rbnkyNTZt?=
 =?utf-8?B?QkNqbWIzNm5lZE12dUhHNitzRXBCVDdLNVV4L1krM1pJVzkzQnYxYXZ2QTFo?=
 =?utf-8?B?QWhrUUErSm5RRjVOMlJqTWN3VzJMSFZrTzNJa2tyeXRENVNuZVJvRkN6ZXBx?=
 =?utf-8?B?WlpCSjBTdXZYT1pGSjFhVUVHOGJtOWxpcXlndEJMbDdrLzU3Sm51SHNyaS9t?=
 =?utf-8?B?ZU85dVZ1VGFjZ1pXYVhxMkd1Vnpmd3dtK1ZsR0xyRkg2eHdFb2I0KzJFdVhU?=
 =?utf-8?B?WEZBd0huTVE3cXEyRVJmMm9jdzlYbGdwdHdQR3FESVVVVnhsek1TZ3JZQ0xt?=
 =?utf-8?B?VTFIdThoait5Wnp3anU1U21CQTZob2dyNWdFTlRZNGdjd2hoQy93T29aU1Ft?=
 =?utf-8?B?UGNIanVUcEFLM2phZUl5a2tSNjNJYlVoaC9sOHZFNWZROFZuNnYvOWNaQjJi?=
 =?utf-8?B?YS9YTUE5endDVlMyOGc3NFY3SXYvbGNxb1Q3aFRhdW5WSmtwd2xtclFwUkk3?=
 =?utf-8?B?bTQvOG9MQ3Z0SVFBV2JaaVFnUk1URGIxbktNQWxMVkhxNEs2bGM5QUl4TlBn?=
 =?utf-8?B?YUhDUTFkc01CbEY2bnlQem5qUTdhVVdnMExlc2k2dElpUE8vM0RlM29QRFU3?=
 =?utf-8?B?RzVPRWNBdEVIK05XNklqaFZYRFlpZ1lrd1kwQ1R1VXFuY3VOdGVuc2FwYVky?=
 =?utf-8?B?SDd4WTZkMndGSUNtUGM2RkhNYlF5bEYybjNUREhJQ0Q3OU5BeFV0Y0cvNEo5?=
 =?utf-8?B?VmViUXFRdVQ2dGIva3Y0R1pCbTVOcThnM1ZoSzB2NHMwOUhjdEIzT2dmMjc5?=
 =?utf-8?B?cEZROWZYem5SV250QlI0bmdYOEZ0YkI1bGNSZk1GMGhxUGQ2bjMxc0lEVjdo?=
 =?utf-8?B?T0tURkZ6cnlETTR6bGwvWEZvSDZ3Z0p1MDNzR1lhWC9kemMxOXlEU043K1hV?=
 =?utf-8?B?akpuOWpLYS9UUGpacFJyeHRZYW1MYmdhK2llM2xaWmFKU3RMVFk5MWR3Y1Vv?=
 =?utf-8?B?dy9QOEtEbDZvYlpKK0xnRnB3eVl5LzBpU0Z4Qk1SbWcrdHlFQkpvMmpxYkJB?=
 =?utf-8?Q?C5pTpjDTvPf2zOhG8igm+1JPv4Od1UykF33WkRE58CDrR?=
X-MS-Exchange-AntiSpam-MessageData-1: YMm7Hvd6g4ecIA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b90e9be8-19bc-47da-00c5-08df5c18a3d8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:00.9359 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uym0JwKxShY48Rf+wV5+DW8OleVApCo/LiVTbXgrgMWswnAu/ZWwuSWEKo8lyfvK5KCwx1HmPmB0AxpLvgkC3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 firmware suspends GSP-RM on a GSP_SUSPEND request, a GMC
command whose payload is one word of flags. GSP-RM sends no response on
the message queue, and reports the completed suspend in the GSP falcon's
MAILBOX0 register instead.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: use bitfield and drop the FromBytes/AsBytes impls.]
[acourbot: set GMCAPI_GSP_SUSPEND_FLAGS_HIBERNATE for Level7.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 46 +++++++++++++++++++++++++++----
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 19 +++++++++++++
 2 files changed, 59 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index 884bccc33759..b17892ff9e8d 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -15,16 +15,23 @@
 use crate::{
     gpu::Chipset,
     gsp::{
-        cmdq::gmc::{
-            CommandToGsp,
-            MessageFromGsp,
-            GMC_MAX_PAYLOAD_SIZE, //
+        cmdq::{
+            gmc::{
+                CommandToGsp,
+                MessageFromGsp,
+                GMC_MAX_PAYLOAD_SIZE, //
+            },
+            NoReply, //
+        },
+        commands::{
+            GspStaticInfo,
+            PowerStateLevel, //
         },
-        commands::GspStaticInfo,
         fw::{
             commands::{
                 GspInitRequest,
-                GspInitResponseSchema, //
+                GspInitResponseSchema,
+                GspSuspendFlags, //
             },
             GmcCommandId, //
         },
@@ -103,6 +110,33 @@ fn init_variable_payload(
     }
 }
 
+/// The `GSP_SUSPEND` command, which suspends GSP-RM.
+///
+/// GSP-RM sends no reply on the message queue. It reports the completed suspend in the GSP
+/// falcon's `MAILBOX0` register instead.
+pub(crate) struct GspSuspend {
+    level: PowerStateLevel,
+}
+
+impl GspSuspend {
+    /// Creates a `GSP_SUSPEND` command for the given [`PowerStateLevel`].
+    pub(crate) fn new(level: PowerStateLevel) -> Self {
+        Self { level }
+    }
+}
+
+impl CommandToGsp for GspSuspend {
+    const COMMAND: GmcCommandId = GmcCommandId::GspSuspend;
+    type Command = u64;
+    type Reply = NoReply;
+    const MAX_REPLY_SIZE: u32 = 0;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        u64::from(GspSuspendFlags::from(self.level))
+    }
+}
+
 impl MessageFromGsp for GspStaticInfo {
     type InitError = Error;
 
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 209098dc4f6b..33002a8566bb 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -280,6 +280,25 @@ pub(crate) fn is_power_transition(self) -> bool {
     }
 }
 
+bitfield! {
+    /// Flags of the `GSP_SUSPEND` GMC command.
+    pub(crate) struct GspSuspendFlags(u64) {
+        /// GSP is being suspended as part of a power management transition (S3, hibernate, etc.)
+        /// rather than a full unload.
+        0:0 pm_transition => bool;
+        /// Hibernate (suspend to disk).
+        2:2 hibernate => bool;
+    }
+}
+
+impl From<PowerStateLevel> for GspSuspendFlags {
+    fn from(level: PowerStateLevel) -> Self {
+        Self::zeroed()
+            .with_pm_transition(level.is_power_transition())
+            .with_hibernate(level == PowerStateLevel::Level7)
+    }
+}
+
 /// Payload of the `UnloadingGuestDriver` command and message.
 #[repr(transparent)]
 #[derive(Clone, Copy, Debug, Zeroable)]

-- 
2.56.1

