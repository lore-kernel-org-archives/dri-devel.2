Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A24E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IJl9Hzb4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76BD410FA5D;
	Wed, 16 Dec 2026 02:30:10 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E95C10F7E7
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yf3p7uWCpwoKdwAuj891nTUg0T8q8NdqnESYkhM87rKVSY4fnu7EJjAPg9A23VhOpwfRa6TUV+ksZdMAmdsSA4V2cloKB42fUCzYH0uWCA1c7VNJ7N9N4YECKklGfvXLWUPr6HEP5kM6DKfMzrnis09vVVJsH0HEYc3jV2zkXYy+y9imFAFpTnyLqIc4pYzPxE1TaasPx7e6hoUc3TelElxqyogpjbyBx0IJxAcAI1RAEV41OIHa8AqfBq3dPY+lqjJ8myMUzMeKDg+13LtpzOCO0CTtlmHKdePGeOivUQxN2KU25z3dH6f8pEXGly/o/1DgOUgjKSEatN1B08CvnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DQMStw+ZpzetQDvlX7D7WEB0DzTeBMlYEah18jOHlBA=;
 b=DZ6XXvQaq0fkEEaay2TqiZ2niJI5KnGQdG7FWSpggq/Ww9LeXtdGHWlGpv5tz68UOWI12LL7A3NzEYY10DcQ2QSf6PUo8j7AClalFdKC/IFMkqMhUsklmcVkUySAYvL4c9TkXtNOgj42JJcHLkJ5T/D+e3OzHIH08IYWf+Zngrg6BEL6wJ179V2X0LgtvCFFSjTA8UAN/Htvd6leYFgfw8Dseq7V8+Pu1aOHqX5ZZHn5vrHnb4zbaErcF0xpz0AudMNMjGqavUO5gncWdpi0W8gWmWt17axJFkM8xvMZQ8sD1g9Uk6fi1eAVNzzTWtr4lEt0P/4Wowb47FASq/+CHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DQMStw+ZpzetQDvlX7D7WEB0DzTeBMlYEah18jOHlBA=;
 b=IJl9Hzb467hmGv4x4a9Gp/bsRHtENguhMOV0jmJMqFaFalb0BgTnKdzegS/mWPQR1pPhXRl9SKlhCg3KDWlSajVXV7cxzh6TJxRd8bZfI2icIa1hwNk10wEMyS0pOh6ZL8HSOi1IGrmTPR9mRFftuw09BS5gknFoyztXxWX8dBFrL2D+uHyaPeIsT8Skm7Q7eRiem3HjYW5EoMCEzDwbK8LLgeu6shy+uIAZgupQX/4b+kqyWNyihiBALrRpVk4BDUr+NDxfPw8MHCZh3kYetQoMfqb57NfZUxz+nv4yCZofed0ZfHT4y+kjZcKKPy2co6edXL1w1rSX1XtcnvCNmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:32 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:32 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:51 +0900
Subject: [PATCH v3 16/18] gpu: nova-core: gsp: delete the GSP sequencer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-16-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0027.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 42183ac4-3f2e-41ff-5c84-08df5b1c6ad7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|6133799003|3023799007|921020|18002099003|22082099003|261022075727099003|261022115727099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261102124527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8OfQS8WBpx1BnXng3R+yY+hxmydYvi39NelV4oYFYXLqYEZDjU66up4+8xCFkzzCPQcMlJMNEzn5KOFKRDgLafWRMbKNwq953glFwcn7FDo1y9ZMPxv83GDKX2T8Utd7nAkLJi8QxFuRo7uojPS7xF8pLJeGdVAAVra3hjAu7HsGWH8r9d7gNdJHsQjGSINYR/xx3rL0arU76Iw7Nsg72w2NRr7Yj7aEejnpylOlVsVV0kaey4v0DkyPHm55+9/fNMphwZ9V535Crr6KlX+RTAN/5DR4VMa8BCiUqfaa9ReHsPrTfhNibM9nThSy47QIHwEgmxPXJnJvGvUUAtvZYlYOx1cx77EmysxrCaov8sFH3rD/Nk4u7biQMHWVVjTHiopuTt/5na82G1kcgSaLxlv3aRo06HPXuObWF5ZiH/ZlTLb0SAD4gIZ+RLMFqiF1ckhUfpj5pPXFzSB+bIZ6OB1avbOQ05cCfOqa658MhznJg3MBhjm+cl5SWJWjWn/cQv69CAnGH4lMyzOSG78oRL4bC8KC8VFA8d+0JwgPeJOi7PrMYekePkuCcHJnHu5jf49GP3C+f8m4ao8k7X4CS0NGv4Z1JSveG7+3JQaNrK+sfxIxs3fVHVTUjeykG53ljN7SYp9TamNH5w/Ss9BtAKIUBho3F5TrmOD3Iyz21teIH+9oHiJfaDGyVFvqGccrJey4wIsL5o/fd+ldXtzRAg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261022075727099003)(261022115727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261102124527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qm5wVFFLQWFBUG1mRHpldGpkZEp6elFrbnJzSlMzQ3VHOGZnNU9rTytnbTJr?=
 =?utf-8?B?enQyUlhuUFJ3TFB1Y0JycVJMcVJLVTgxSVpWZ2svK1dlMkV3NDFtaEY0czJ4?=
 =?utf-8?B?SVdXSHFNV0NWR3pQMTBtSENDREM5b3N2b3hsZkFkL0NNYWliR2h4d3o0Unh0?=
 =?utf-8?B?V1hlZEJiLy9JNDZIdFg0aG50THhDcm1SeWp5Q0ltS1hkWXY1Z2d6RTRxV01i?=
 =?utf-8?B?eUp1czByZEtxMVp6R2JZVDk1TUdxRmtpczNTaVJWbFhVWUhoQWtFTVlUY0po?=
 =?utf-8?B?OWFjV0wrTmNFUloxWlFBd0FHdjVzS3FrZ2Iva3YrZDZ5YWFHZXRFdGVlZFZv?=
 =?utf-8?B?YlkxTUI0SzByYlNGZGF5ZWpnQWJnVGZ2ZzlaUlR6ZXZCTWc3SDRlc3FEajhM?=
 =?utf-8?B?QTVUVCsvbmpIcUprdWVVbU5GVW9INm5IUE9sd21WU20vN2xzTFJTK3Z2emRF?=
 =?utf-8?B?aFoza3g2c0JwdjZPUk9qcXYxT1hNQVRxVHl5cmp2aGlZdk1qREpvTkVrQkRS?=
 =?utf-8?B?MUNOeHRGTWVveDBtak4ydVpSYU9TcXZuRWU5RXhyVm4xVnEzbmhsMmh1RkVr?=
 =?utf-8?B?ZWNTblZUeW1JWnhocFFYR0ZQdXlxdzBoNUlZZ1V0OWkzcmMyTDRQREpSa2NJ?=
 =?utf-8?B?R0d3eU44cWppcXpXbzNMWXJMT1JPUFlLQ1VvRGhYMDFiU2RhLzRkNXlzaHpR?=
 =?utf-8?B?TmlxRU5KMEZ3R09TdjRUdVVCcTB5bzN2dlcvcGhxd3RMcmU2WEFHVGpqSU9u?=
 =?utf-8?B?S2hQaFJOcnZWOXhDVy8zb1pBTEhmNWVjK0hDZSt2RnhvK0MyQU0wdmpzMTda?=
 =?utf-8?B?M0tPSTNONHhxUWZmRWFFeGk1U1MyT2JkSVhkeDl5M21SSmViU1pqL2o2NFFz?=
 =?utf-8?B?UXM4NE81SlVpTmllTEhra0FZT2pPa3NGaG01K29zbTR1UFEycVR4V2RyU2FM?=
 =?utf-8?B?cnZpa3RhTElSRDhiSE1TUkFEWXQvNHRLRmUzMEdMS1F1TUNaR09TV3RrUmdG?=
 =?utf-8?B?Z2tMM0IrbitZS08vaTRwRDAyUzBQUHkwODNEa01KZUgxQWw4d2NxcFRWWkhp?=
 =?utf-8?B?Tk5jV2U4djJFZlhHenpJSWhwV0tUaXVQTThCclBBTFZEZjZ4dUx6UXZaSFZy?=
 =?utf-8?B?dzR4YTJTRmFSYU5zWm9yYzR5aFkwVHNvdU1GakNsZGszajE2a3EvUkhNelBi?=
 =?utf-8?B?N3VVMWFrSDJkUjdpb3gvVC93bDVFV0haeXhzWmhHTmc4enY4ekVzRUhBbWt5?=
 =?utf-8?B?WndYN25hSkg0ME5xUWYyQ3F5bXVxYXRlRXBCR1o0TnpJamI3bHRxMlJDbTVi?=
 =?utf-8?B?QmovRitNclhJeE5DTzI3WFVsY2JtMDNhZW9IV1RPRUNkRlRRWWNaQXk0K3lD?=
 =?utf-8?B?OHAxeVlqZm80Zit5cllLS3FnOEUwMGlpUldQcFlGZGVMK2M5ZkdWWjA1NUFo?=
 =?utf-8?B?TXZnNmFKeSs4ZVV6MzRHWUl3b0RUTWVUYjRQWk84WnBqTDY5Z0Viamw1Y05o?=
 =?utf-8?B?S3VVTkpySlIzamF3M1lZbzBCNnNoTnBQS3FDam5oWTNBd3laTXVaY1cyaU02?=
 =?utf-8?B?T0ZOdjNmbUYvait1azY1MGRjeFRtNzZHc21taHBucjlqL3VDcWVjeENhSXpQ?=
 =?utf-8?B?enJZWHhRVzAvODJOSHF2M2c3WG5rUHd4RnBQaFJrZzdYd0tsTmFhUVdGL2pE?=
 =?utf-8?B?Zkk5U1lCTGp4ZGtWa3FqaDR0V3BMWUptaC9QVEhiM0p5LzJDWnI0YXZjS05F?=
 =?utf-8?B?V3NzeGVZcWUxQ3pjUmJNQi96TnNQSjFzUXBvTTNrOHlFRWZUaVBXaUQ4anNs?=
 =?utf-8?B?UmhzeFh3UFVEckVzZFRTRVo2RDgwQUJoa0ltKzg4NHpTTW1nZUs0SmRBa2ZS?=
 =?utf-8?B?aUtIempYcDhhTWRwaDN2cURsK0ozNVRHenVKUWlyN29lNGFRanRYNkVlNzQ3?=
 =?utf-8?B?d0FkcEVkQW9zcnVabW5hYXVWU3QxYmtZMzlJMmg0VDRpUUFMenBqVDFCYjRN?=
 =?utf-8?B?bEZYejVzVFlSMG1JQ2o0NlBVMmJRVlhOS0IzbGZ1SGVldTl2Qm9SRldPLy9w?=
 =?utf-8?B?UG9hUmt2N01sV2F1elI5U0QvRkNBVDRzdzJnRkI2LzZnSms2dEFHanFrZTV0?=
 =?utf-8?B?bXNNMnhFV3ZCQ3NuV0t6cndFQ0EwaFZnNXU1bUpYRnAzSjMzYzdHZkkrb1ZR?=
 =?utf-8?B?Ynd6N21ybHROa2VhTG5Wa01ZRGxEZlV4d1lOMmRqbDMrUWRrMmlWaVpYQXhN?=
 =?utf-8?B?clBnWFpUd3ZxRm5IaC95YmlwUU9lZDF3c05BV0FRMSszMEZydFdEYUdBMU8x?=
 =?utf-8?B?aHh6VC9ZYmpXQ21aUkhHc25xaUFkTUtDM2o1TzA3S2JBamZKazFXajg3TElJ?=
 =?utf-8?Q?YFKKJ2Pz+MB7F8Q/xCwYuuolhIS3Hr8JU+5mGyAnAEGA8?=
X-MS-Exchange-AntiSpam-MessageData-1: +Q6xSSBdNT11lw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42183ac4-3f2e-41ff-5c84-08df5b1c6ad7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:32.3692 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DZWctxPljxRKk/XfD3BS0U3AFMMuMjgPo6cSuqud0Bws9Rsa/W29FTUMXgi92FhI/IdoB6jAjcFlWKbEzacmFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

With the switch to the r000 GSP firmware, load-and-execute GMC events
replaced the command sequences that the r570 GSP-RM sent for the GSP
sequencer to run, leaving the sequencer module unused.

Delete the GSP sequencer module along with its firmware wrapper types,
RPC event variant, and the post_boot HAL hook. Also remove the
now-unused `SBufferIter::flush_into_kvec`, as we have `flush_into_kvvec`
which is a better alternative for future similar uses.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs        |   4 +-
 drivers/gpu/nova-core/gsp.rs           |   1 -
 drivers/gpu/nova-core/gsp/fw.rs        | 275 -------------------------
 drivers/gpu/nova-core/gsp/hal.rs       |  14 --
 drivers/gpu/nova-core/gsp/hal/tu102.rs |  12 --
 drivers/gpu/nova-core/gsp/load_exec.rs |   2 +-
 drivers/gpu/nova-core/gsp/sequencer.rs | 353 ---------------------------------
 drivers/gpu/nova-core/sbuffer.rs       |  16 --
 8 files changed, 3 insertions(+), 674 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 79d87747423f..b2e74fa69c88 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -303,7 +303,7 @@ pub(crate) fn imem_size(&self) -> usize {
     }
 
     /// Resets DMA-related registers.
-    pub(crate) fn dma_reset(&self) {
+    fn dma_reset(&self) {
         self.pfalcon.update(regs::NV_PFALCON_FBIF_CTL, |v| {
             v.with_allow_phys_no_ctx(true)
         });
@@ -603,7 +603,7 @@ fn load(&self, image: &FalconImage<'_>) -> Result {
     }
 
     /// Wait until the falcon CPU is halted.
-    pub(crate) fn wait_till_halted(&self) -> Result<()> {
+    fn wait_till_halted(&self) -> Result<()> {
         // TIMEOUT: arbitrarily large value, firmwares should complete in less than 2 seconds.
         read_poll_timeout(
             || Ok(self.pfalcon.read(regs::NV_PFALCON_FALCON_CPUCTL)),
diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index b96f1ffeac5a..e3cf675d013c 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -25,7 +25,6 @@
 mod logbuffer;
 mod nvkv;
 mod regs;
-mod sequencer;
 
 use logbuffer::LogBuffers;
 pub(crate) use logbuffer::RetainedLogs;
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index edeaa2ae71df..ceabaef8cf87 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -304,7 +304,6 @@ pub(crate) enum MsgFunction {
     GspInitDone = bindings::NV_VGPU_MSG_EVENT_GSP_INIT_DONE,
     GspLockdownNotice = bindings::NV_VGPU_MSG_EVENT_GSP_LOCKDOWN_NOTICE,
     GspPostNoCat = bindings::NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD,
-    GspRunCpuSequencer = r570_144::NV_VGPU_MSG_EVENT_GSP_RUN_CPU_SEQUENCER,
     MmuFaultQueued = bindings::NV_VGPU_MSG_EVENT_MMU_FAULT_QUEUED,
     OsErrorLog = bindings::NV_VGPU_MSG_EVENT_OS_ERROR_LOG,
     PostEvent = bindings::NV_VGPU_MSG_EVENT_POST_EVENT,
@@ -351,9 +350,6 @@ fn try_from(value: u32) -> Result<MsgFunction> {
             bindings::NV_VGPU_MSG_EVENT_GSP_INIT_DONE => Ok(MsgFunction::GspInitDone),
             bindings::NV_VGPU_MSG_EVENT_GSP_LOCKDOWN_NOTICE => Ok(MsgFunction::GspLockdownNotice),
             bindings::NV_VGPU_MSG_EVENT_GSP_POST_NOCAT_RECORD => Ok(MsgFunction::GspPostNoCat),
-            r570_144::NV_VGPU_MSG_EVENT_GSP_RUN_CPU_SEQUENCER => {
-                Ok(MsgFunction::GspRunCpuSequencer)
-            }
             bindings::NV_VGPU_MSG_EVENT_MMU_FAULT_QUEUED => Ok(MsgFunction::MmuFaultQueued),
             bindings::NV_VGPU_MSG_EVENT_OS_ERROR_LOG => Ok(MsgFunction::OsErrorLog),
             bindings::NV_VGPU_MSG_EVENT_POST_EVENT => Ok(MsgFunction::PostEvent),
@@ -371,277 +367,6 @@ fn from(value: MsgFunction) -> Self {
     }
 }
 
-/// Sequencer buffer opcode for GSP sequencer commands.
-#[derive(Copy, Clone, Debug, PartialEq)]
-#[repr(u32)]
-pub(crate) enum SeqBufOpcode {
-    // Core operation opcodes
-    CoreReset = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESET,
-    CoreResume = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESUME,
-    CoreStart = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_START,
-    CoreWaitForHalt = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_WAIT_FOR_HALT,
-
-    // Delay opcode
-    DelayUs = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_DELAY_US,
-
-    // Register operation opcodes
-    RegModify = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY,
-    RegPoll = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL,
-    RegStore = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_STORE,
-    RegWrite = r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE,
-}
-
-impl TryFrom<u32> for SeqBufOpcode {
-    type Error = kernel::error::Error;
-
-    fn try_from(value: u32) -> Result<SeqBufOpcode> {
-        match value {
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESET => {
-                Ok(SeqBufOpcode::CoreReset)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_RESUME => {
-                Ok(SeqBufOpcode::CoreResume)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_START => {
-                Ok(SeqBufOpcode::CoreStart)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_CORE_WAIT_FOR_HALT => {
-                Ok(SeqBufOpcode::CoreWaitForHalt)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_DELAY_US => Ok(SeqBufOpcode::DelayUs),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_MODIFY => {
-                Ok(SeqBufOpcode::RegModify)
-            }
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_POLL => Ok(SeqBufOpcode::RegPoll),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_STORE => Ok(SeqBufOpcode::RegStore),
-            r570_144::GSP_SEQ_BUF_OPCODE_GSP_SEQ_BUF_OPCODE_REG_WRITE => Ok(SeqBufOpcode::RegWrite),
-            _ => Err(EINVAL),
-        }
-    }
-}
-
-impl From<SeqBufOpcode> for u32 {
-    fn from(value: SeqBufOpcode) -> Self {
-        // CAST: `SeqBufOpcode` is `repr(u32)` and can thus be cast losslessly.
-        value as u32
-    }
-}
-
-/// Wrapper for GSP sequencer register write payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegWritePayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_WRITE);
-
-impl RegWritePayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the value to write.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegWritePayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegWritePayload {}
-
-/// Wrapper for GSP sequencer register modify payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegModifyPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_MODIFY);
-
-impl RegModifyPayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the mask to apply.
-    pub(crate) fn mask(&self) -> u32 {
-        self.0.mask
-    }
-
-    /// Returns the value to write.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegModifyPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegModifyPayload {}
-
-/// Wrapper for GSP sequencer register poll payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegPollPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_POLL);
-
-impl RegPollPayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the mask to apply.
-    pub(crate) fn mask(&self) -> u32 {
-        self.0.mask
-    }
-
-    /// Returns the expected value.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-
-    /// Returns the timeout in microseconds.
-    pub(crate) fn timeout(&self) -> u32 {
-        self.0.timeout
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegPollPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegPollPayload {}
-
-/// Wrapper for GSP sequencer delay payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct DelayUsPayload(r570_144::GSP_SEQ_BUF_PAYLOAD_DELAY_US);
-
-impl DelayUsPayload {
-    /// Returns the delay value in microseconds.
-    pub(crate) fn val(&self) -> u32 {
-        self.0.val
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for DelayUsPayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for DelayUsPayload {}
-
-/// Wrapper for GSP sequencer register store payload.
-#[repr(transparent)]
-#[derive(Copy, Clone, Debug)]
-pub(crate) struct RegStorePayload(r570_144::GSP_SEQ_BUF_PAYLOAD_REG_STORE);
-
-impl RegStorePayload {
-    /// Returns the register address.
-    pub(crate) fn addr(&self) -> u32 {
-        self.0.addr
-    }
-
-    /// Returns the storage index.
-    #[allow(unused)]
-    pub(crate) fn index(&self) -> u32 {
-        self.0.index
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RegStorePayload {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RegStorePayload {}
-
-/// Wrapper for GSP sequencer buffer command.
-#[repr(transparent)]
-pub(crate) struct SequencerBufferCmd(r570_144::GSP_SEQUENCER_BUFFER_CMD);
-
-impl SequencerBufferCmd {
-    /// Returns the opcode as a `SeqBufOpcode` enum, or error if invalid.
-    pub(crate) fn opcode(&self) -> Result<SeqBufOpcode> {
-        self.0.opCode.try_into()
-    }
-
-    /// Returns the register write payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegWrite`.
-    pub(crate) fn reg_write_payload(&self) -> Result<RegWritePayload> {
-        if self.opcode()? != SeqBufOpcode::RegWrite {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegWrite`, so union contains valid `RegWritePayload`.
-        Ok(RegWritePayload(unsafe { self.0.payload.regWrite }))
-    }
-
-    /// Returns the register modify payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegModify`.
-    pub(crate) fn reg_modify_payload(&self) -> Result<RegModifyPayload> {
-        if self.opcode()? != SeqBufOpcode::RegModify {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegModify`, so union contains valid `RegModifyPayload`.
-        Ok(RegModifyPayload(unsafe { self.0.payload.regModify }))
-    }
-
-    /// Returns the register poll payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegPoll`.
-    pub(crate) fn reg_poll_payload(&self) -> Result<RegPollPayload> {
-        if self.opcode()? != SeqBufOpcode::RegPoll {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegPoll`, so union contains valid `RegPollPayload`.
-        Ok(RegPollPayload(unsafe { self.0.payload.regPoll }))
-    }
-
-    /// Returns the delay payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::DelayUs`.
-    pub(crate) fn delay_us_payload(&self) -> Result<DelayUsPayload> {
-        if self.opcode()? != SeqBufOpcode::DelayUs {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `DelayUs`, so union contains valid `DelayUsPayload`.
-        Ok(DelayUsPayload(unsafe { self.0.payload.delayUs }))
-    }
-
-    /// Returns the register store payload by value.
-    ///
-    /// Returns an error if the opcode is not `SeqBufOpcode::RegStore`.
-    pub(crate) fn reg_store_payload(&self) -> Result<RegStorePayload> {
-        if self.opcode()? != SeqBufOpcode::RegStore {
-            return Err(EINVAL);
-        }
-        // SAFETY: Opcode is verified to be `RegStore`, so union contains valid `RegStorePayload`.
-        Ok(RegStorePayload(unsafe { self.0.payload.regStore }))
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for SequencerBufferCmd {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for SequencerBufferCmd {}
-
-/// Wrapper for GSP run CPU sequencer RPC.
-#[repr(transparent)]
-pub(crate) struct RunCpuSequencer(r570_144::rpc_run_cpu_sequencer_v17_00);
-
-impl RunCpuSequencer {
-    /// Returns the command index.
-    pub(crate) fn cmd_index(&self) -> u32 {
-        self.0.cmdIndex
-    }
-}
-
-// SAFETY: This struct only contains integer types for which all bit patterns are valid.
-unsafe impl FromBytes for RunCpuSequencer {}
-
-// SAFETY: Padding is explicit and will not contain uninitialized data.
-unsafe impl AsBytes for RunCpuSequencer {}
-
 /// Struct containing the arguments required to pass a memory buffer to the GSP
 /// for use during initialisation.
 ///
diff --git a/drivers/gpu/nova-core/gsp/hal.rs b/drivers/gpu/nova-core/gsp/hal.rs
index caf249f37445..49f5752cc71a 100644
--- a/drivers/gpu/nova-core/gsp/hal.rs
+++ b/drivers/gpu/nova-core/gsp/hal.rs
@@ -41,20 +41,6 @@ fn boot<'gpu>(
         ctx: &mut GspBootContext<'_, 'gpu>,
         gsp_fw: &GspFirmware<'gpu>,
     ) -> Result<Option<super::UnloadBundle<'gpu>>>;
-
-    /// Performs HAL-specific post-GSP boot tasks.
-    ///
-    /// This method is called by the GSP boot code after the GSP is confirmed to be running, and
-    /// after the initialization commands have been pushed onto its queue.
-    #[expect(dead_code)]
-    fn post_boot(
-        &self,
-        _gsp: &Gsp<'_>,
-        _ctx: &mut GspBootContext<'_, '_>,
-        _gsp_fw: &GspFirmware<'_>,
-    ) -> Result {
-        Ok(())
-    }
 }
 
 /// Returns the names of the firmware files required to boot the GSP of `chipset`, in addition to
diff --git a/drivers/gpu/nova-core/gsp/hal/tu102.rs b/drivers/gpu/nova-core/gsp/hal/tu102.rs
index 2c95d178b020..8742910aa623 100644
--- a/drivers/gpu/nova-core/gsp/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gsp/hal/tu102.rs
@@ -40,7 +40,6 @@
             UnloadBundle, //
         },
         regs,
-        sequencer::GspSequencer,
         Gsp,
         GspBootContext,
         GspFwWprMeta, //
@@ -313,17 +312,6 @@ fn boot<'gpu>(
 
         Ok(unload_guard.dismiss())
     }
-
-    fn post_boot(
-        &self,
-        gsp: &Gsp<'_>,
-        ctx: &mut GspBootContext<'_, '_>,
-        gsp_fw: &GspFirmware<'_>,
-    ) -> Result {
-        GspSequencer::run(&gsp.cmdq, ctx, &gsp.libos, gsp_fw.bootloader.app_version)?;
-
-        Ok(())
-    }
 }
 
 /// The TU102 HAL requires the use of the FWSEC bootloader.
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 7d379eb13e02..624f314af8f2 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -75,7 +75,7 @@
 ///   the GSP falcon is not active.
 ///
 /// Errors from the reset of the GSP falcon are propagated as-is.
-pub(super) fn resume_gsp_rm(
+fn resume_gsp_rm(
     dev: &device::Device,
     gsp_falcon: &Falcon<'_, Gsp>,
     sec2_falcon: &Falcon<'_, Sec2>,
diff --git a/drivers/gpu/nova-core/gsp/sequencer.rs b/drivers/gpu/nova-core/gsp/sequencer.rs
deleted file mode 100644
index 9f2d99739e62..000000000000
--- a/drivers/gpu/nova-core/gsp/sequencer.rs
+++ /dev/null
@@ -1,353 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-
-//! GSP Sequencer implementation for Pre-hopper GSP boot sequence.
-
-use core::array;
-
-use kernel::{
-    device,
-    dma::Coherent,
-    io::{
-        poll::read_poll_timeout,
-        Io, //
-    },
-    num::casts::FromSafeCast,
-    prelude::*,
-    time::{
-        delay::fsleep,
-        Delta, //
-    },
-    transmute::FromBytes, //
-};
-
-use crate::{
-    driver::Bar0,
-    falcon::{
-        gsp::Gsp,
-        sec2::Sec2,
-        Falcon, //
-    },
-    gsp::{
-        cmdq::{
-            rpc::MessageFromGsp,
-            Cmdq, //
-        },
-        fw,
-        load_exec,
-        GspBootContext,
-        LibosMemoryRegionInitArgument, //
-    },
-    sbuffer::SBufferIter,
-};
-
-/// GSP Sequencer information containing the command sequence and data.
-struct GspSequence {
-    /// Current command index for error reporting.
-    cmd_index: u32,
-    /// Command data buffer containing the sequence of commands.
-    cmd_data: KVec<u8>,
-}
-
-impl MessageFromGsp for GspSequence {
-    const FUNCTION: fw::MsgFunction = fw::MsgFunction::GspRunCpuSequencer;
-    type InitError = Error;
-    type Message = fw::RunCpuSequencer;
-
-    fn read(
-        msg: &Self::Message,
-        sbuffer: &mut SBufferIter<array::IntoIter<&[u8], 2>>,
-    ) -> Result<Self, Self::InitError> {
-        let cmd_data = sbuffer.flush_into_kvec(GFP_KERNEL)?;
-        Ok(GspSequence {
-            cmd_index: msg.cmd_index(),
-            cmd_data,
-        })
-    }
-}
-
-const CMD_SIZE: usize = size_of::<fw::SequencerBufferCmd>();
-
-/// GSP Sequencer Command types with payload data.
-/// Commands have an opcode and an opcode-dependent struct.
-#[allow(clippy::enum_variant_names)]
-#[derive(Debug)]
-pub(crate) enum GspSeqCmd {
-    RegWrite(fw::RegWritePayload),
-    RegModify(fw::RegModifyPayload),
-    RegPoll(fw::RegPollPayload),
-    DelayUs(fw::DelayUsPayload),
-    RegStore(fw::RegStorePayload),
-    CoreReset,
-    CoreStart,
-    CoreWaitForHalt,
-    CoreResume,
-}
-
-impl GspSeqCmd {
-    /// Creates a new `GspSeqCmd` from raw data returning the command and its size in bytes.
-    pub(crate) fn new(data: &[u8], dev: &device::Device) -> Result<(Self, usize)> {
-        let fw_cmd = fw::SequencerBufferCmd::from_bytes(data).ok_or(EINVAL)?;
-        let opcode_size = core::mem::size_of::<u32>();
-
-        let (cmd, size) = match fw_cmd.opcode()? {
-            fw::SeqBufOpcode::RegWrite => {
-                let payload = fw_cmd.reg_write_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegWrite(payload), size)
-            }
-            fw::SeqBufOpcode::RegModify => {
-                let payload = fw_cmd.reg_modify_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegModify(payload), size)
-            }
-            fw::SeqBufOpcode::RegPoll => {
-                let payload = fw_cmd.reg_poll_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegPoll(payload), size)
-            }
-            fw::SeqBufOpcode::DelayUs => {
-                let payload = fw_cmd.delay_us_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::DelayUs(payload), size)
-            }
-            fw::SeqBufOpcode::RegStore => {
-                let payload = fw_cmd.reg_store_payload()?;
-                let size = opcode_size + size_of_val(&payload);
-                (GspSeqCmd::RegStore(payload), size)
-            }
-            fw::SeqBufOpcode::CoreReset => (GspSeqCmd::CoreReset, opcode_size),
-            fw::SeqBufOpcode::CoreStart => (GspSeqCmd::CoreStart, opcode_size),
-            fw::SeqBufOpcode::CoreWaitForHalt => (GspSeqCmd::CoreWaitForHalt, opcode_size),
-            fw::SeqBufOpcode::CoreResume => (GspSeqCmd::CoreResume, opcode_size),
-        };
-
-        if data.len() < size {
-            dev_err!(dev, "Data is not enough for command\n");
-            return Err(EINVAL);
-        }
-
-        Ok((cmd, size))
-    }
-}
-
-/// GSP Sequencer for executing firmware commands during boot.
-pub(crate) struct GspSequencer<'a> {
-    /// `Bar0` for register access.
-    bar: Bar0<'a>,
-    /// SEC2 falcon for core operations.
-    sec2_falcon: &'a Falcon<'a, Sec2>,
-    /// GSP falcon for core operations.
-    gsp_falcon: &'a Falcon<'a, Gsp>,
-    /// LibOS memory region init arguments.
-    libos: &'a Coherent<'a, [LibosMemoryRegionInitArgument]>,
-    /// Bootloader application version.
-    bootloader_app_version: u32,
-    /// Device for logging.
-    dev: &'a device::Device,
-}
-
-impl fw::RegWritePayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_write32(self.val(), addr)
-    }
-}
-
-impl fw::RegModifyPayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_read32(addr).and_then(|val| {
-            sequencer
-                .bar
-                .try_write32((val & !self.mask()) | self.val(), addr)
-        })
-    }
-}
-
-impl fw::RegPollPayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        // Default timeout to 4 seconds.
-        let timeout_us = if self.timeout() == 0 {
-            4_000_000
-        } else {
-            i64::from(self.timeout())
-        };
-
-        // First read.
-        sequencer.bar.try_read32(addr)?;
-
-        // Poll the requested register with requested timeout.
-        read_poll_timeout(
-            || sequencer.bar.try_read32(addr),
-            |current| (current & self.mask()) == self.val(),
-            Delta::ZERO,
-            Delta::from_micros(timeout_us),
-        )
-        .map(|_| ())
-    }
-}
-
-impl fw::DelayUsPayload {
-    fn run(&self, _sequencer: &GspSequencer<'_>) -> Result {
-        fsleep(Delta::from_micros(i64::from(self.val())));
-        Ok(())
-    }
-}
-
-impl fw::RegStorePayload {
-    fn run(&self, sequencer: &GspSequencer<'_>) -> Result {
-        let addr = usize::from_safe_cast(self.addr());
-
-        sequencer.bar.try_read32(addr).map(|_| ())
-    }
-}
-
-impl GspSeqCmd {
-    fn run(&self, seq: &GspSequencer<'_>) -> Result {
-        match self {
-            GspSeqCmd::RegWrite(cmd) => cmd.run(seq),
-            GspSeqCmd::RegModify(cmd) => cmd.run(seq),
-            GspSeqCmd::RegPoll(cmd) => cmd.run(seq),
-            GspSeqCmd::DelayUs(cmd) => cmd.run(seq),
-            GspSeqCmd::RegStore(cmd) => cmd.run(seq),
-            GspSeqCmd::CoreReset => {
-                seq.gsp_falcon.reset()?;
-                seq.gsp_falcon.dma_reset();
-                Ok(())
-            }
-            GspSeqCmd::CoreStart => {
-                seq.gsp_falcon.start()?;
-                Ok(())
-            }
-            GspSeqCmd::CoreWaitForHalt => {
-                seq.gsp_falcon.wait_till_halted()?;
-                Ok(())
-            }
-            GspSeqCmd::CoreResume => {
-                // At this point, 'SEC2-RTOS' has been loaded into SEC2 by the sequencer
-                // but neither SEC2-RTOS nor GSP-RM is running yet. This part of the
-                // sequencer will start both.
-                load_exec::resume_gsp_rm(
-                    seq.dev,
-                    seq.gsp_falcon,
-                    seq.sec2_falcon,
-                    seq.libos.dma_address(),
-                    seq.bootloader_app_version,
-                )
-            }
-        }
-    }
-}
-
-/// Iterator over GSP sequencer commands.
-struct GspSeqIter<'a> {
-    /// Command data buffer.
-    cmd_data: &'a [u8],
-    /// Current position in the buffer.
-    current_offset: usize,
-    /// Total number of commands to process.
-    total_cmds: u32,
-    /// Number of commands processed so far.
-    cmds_processed: u32,
-    /// Device for logging.
-    dev: &'a device::Device,
-}
-
-impl<'a> GspSeqIter<'a> {
-    fn new(seq: &'a GspSequence, dev: &'a device::Device) -> Self {
-        Self {
-            cmd_data: &seq.cmd_data,
-            current_offset: 0,
-            total_cmds: seq.cmd_index,
-            cmds_processed: 0,
-            dev,
-        }
-    }
-}
-
-impl<'a> Iterator for GspSeqIter<'a> {
-    type Item = Result<GspSeqCmd>;
-
-    fn next(&mut self) -> Option<Self::Item> {
-        // Stop if we've processed all commands or reached the end of data.
-        if self.cmds_processed >= self.total_cmds || self.current_offset >= self.cmd_data.len() {
-            return None;
-        }
-
-        // Check if we have enough data for opcode.
-        if self.current_offset + core::mem::size_of::<u32>() > self.cmd_data.len() {
-            return Some(Err(EIO));
-        }
-
-        let offset = self.current_offset;
-
-        // Handle command creation based on available data,
-        // zero-pad if necessary (since last command may not be full size).
-        let mut buffer = [0u8; CMD_SIZE];
-        let copy_len = if offset + CMD_SIZE <= self.cmd_data.len() {
-            CMD_SIZE
-        } else {
-            self.cmd_data.len() - offset
-        };
-        buffer[..copy_len].copy_from_slice(&self.cmd_data[offset..offset + copy_len]);
-        let cmd_result = GspSeqCmd::new(&buffer, self.dev);
-
-        cmd_result.map_or_else(
-            |_err| {
-                dev_err!(self.dev, "Error parsing command at offset {}\n", offset);
-                None
-            },
-            |(cmd, size)| {
-                self.current_offset += size;
-                self.cmds_processed += 1;
-                Some(Ok(cmd))
-            },
-        )
-    }
-}
-
-impl<'a> GspSequencer<'a> {
-    pub(crate) fn run(
-        cmdq: &Cmdq<'_>,
-        ctx: &'a GspBootContext<'_, '_>,
-        libos: &'a Coherent<'a, [LibosMemoryRegionInitArgument]>,
-        bootloader_app_version: u32,
-    ) -> Result {
-        let seq_info = cmdq.await_rpc_msg::<GspSequence>()?;
-
-        let sequencer = GspSequencer {
-            bar: ctx.bar,
-            sec2_falcon: ctx.sec2_falcon,
-            gsp_falcon: ctx.gsp_falcon,
-            libos,
-            bootloader_app_version,
-            dev: ctx.dev(),
-        };
-
-        dev_dbg!(sequencer.dev, "Running CPU Sequencer commands\n");
-
-        for cmd_result in GspSeqIter::new(&seq_info, sequencer.dev) {
-            match cmd_result {
-                Ok(cmd) => cmd.run(&sequencer)?,
-                Err(e) => {
-                    dev_err!(
-                        sequencer.dev,
-                        "Error running command at index {}\n",
-                        seq_info.cmd_index
-                    );
-                    return Err(e);
-                }
-            }
-        }
-
-        dev_dbg!(
-            sequencer.dev,
-            "CPU Sequencer commands completed successfully\n"
-        );
-        Ok(())
-    }
-}
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 3cc77d114a18..6fe6d548005f 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -160,22 +160,6 @@ pub(crate) fn read_exact(&mut self, mut dst: &mut [u8]) -> Result {
 
         Ok(())
     }
-
-    /// Read all the remaining data into a [`KVec`].
-    ///
-    /// `self` will be empty after this operation.
-    pub(crate) fn flush_into_kvec(&mut self, flags: kernel::alloc::Flags) -> Result<KVec<u8>> {
-        let mut buf = KVec::<u8>::new();
-
-        if let Some(slice) = core::mem::take(&mut self.cur_slice) {
-            buf.extend_from_slice(slice, flags)?;
-        }
-        for slice in &mut self.slices {
-            buf.extend_from_slice(slice, flags)?;
-        }
-
-        Ok(buf)
-    }
 }
 
 impl<'a, I> SBufferIter<I>

-- 
2.56.1

