Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118F7606A697
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DMw/XjZb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7358810E233;
	Tue,  1 Dec 2026 07:16:52 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0AB710F07A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:16:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9mJDCqiYSsFHKKaScSUScwq5xcGgXalsCVBKDzXIVb43od+sAyknlq2RY4/5sEel4bwov1nN3D1GWj1S/MlZAmLbPOX1ffOwbAJzsDzukBPWLTiIDieSyCeMRvQoC6gXJ6Xc1Yh25vgjZpnzL2DIvDRT/puM8nf6wwwMDHvPbjEUDEMQGT+q2XxsHE2yOeh3TMibDy3MLG6T2HBfEhrKDajfiF4/QbTZgD4kxCAMqFp25AWZkSLS1UcpPVYlS+SiAe3jJLSrG1jOuoKHgM3JEV/Bq7dyTo6EWgeHJrbt8UXKjF1rgCH2PbayKsRgQCzlrmm2ryEhtaw/D8WXtnxBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YlNLeZYDNMfze6mYCNzKFBAn7gEki7IdBJRY1oJ8Cho=;
 b=zDhZpz60St2zYUOc4nONKwKWt5L9nEBkxEE9htlh0+2CH0tS6LSNXPwi2aXQ/YnOnIx+EH8iTGSwlpOzOnGBUSHXpGTsYre2qZzJ8SlZGW3K38rsBr/S4Xs/43UgpwaJq4qpuo/S7j940HerGImJPEfw2wZuBKZyIifKTYBO0W5ajxPxRFLKYL0cfxTXqfIesUQtwq/a/Hym5HtV6y5V40xzZPWSrYZTcrZdIYttVPe1N8zQk6O8mSVwo09z4LLFpvVkZ/ytsN7kWvywqeVaxSKc9tsUOIaaOIqSk5oSitO6NrexzJzAtd+ejuNCKDvZKX8Nwng7cwVh0q/6GM0S5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YlNLeZYDNMfze6mYCNzKFBAn7gEki7IdBJRY1oJ8Cho=;
 b=DMw/XjZbbLVY97PDiUEpzRSgWwKMloBlzAHmGz1RCPYfusAA+ijrC7yq1o2W9l7jXrdnqvZxI4PXI3G+z0/JK1lZRAHoLZrwepFnc0n9SJkx9S30mMgQ/+mdw5sGvLyA9u48JEYaDLh5eYv2KAbU9rocY1pOLSrvqYUTcO25Bfoh3kL5k1bXmS2DnHzvUrqYmRqerYbCKOtrLPYGjvvKSjBoeaZklQYdYO92p0gUv48JOs/vYR9mQ7rb34IKHirHhtfffFUTgJ0RrlmxABpda2fU923TMftOLA9ODbsgwIvmpCfjj0PjMMIe42Zx2z36dg01iOxNVq3pI899OGIAhA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH2PR12MB4293.namprd12.prod.outlook.com (2603:10b6:610:7e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:16:33 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:16:33 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 16:16:21 +0900
Subject: [PATCH v3 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-gsp-dbd-v3-3-3ec5deeaed2e@nvidia.com>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
In-Reply-To: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCPR01CA0124.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH2PR12MB4293:EE_
X-MS-Office365-Filtering-Correlation-Id: 30e7c272-cfc6-4741-5bb1-08df4f7b0787
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|10070799003|23010399003|366016|22082099003|18002099003|3023799007|921020|11063799006|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: HWXmgYcCDmAZOlVCsvpSfPImjUd6RQDtLd50MZTU3j2Li2cYISYNtX+55EWl0mQmnhy7Ao7o5OP+lOJ7kRrvYdR9BCIgzlxIXpqEaNTi05KMC+aQhIQKvvxCspsIDiJg5ZVcyYYcBK5REdq+o/dOTtBW739G/GaQcngy6L/OlWMQjrlr5MucI7IfcS40yXAV1SgMykdOiZZ8yqpEnrr9SUix5z2S2UuI+U0v2xsqki6CEAyoifcJdCPn5ONKigUxr2lZjhSNJSyWM64lSMMGb+pzUtZar6m6pTeK3YuJYwpwv+MD6/2HsnvCnZVRA+HM+kBpvvRiyJAiNapQJO+KQGtaVfo6LzYTYpSF/drjDg0jzlQizz301F4ds7ioJJI5afT0vHK9d39Laif4vLoYJmYaTig5FvHg37WOavDDuwDhE1TSYMpagl6c8mlwzLDxV5g3QxDo7XyJ/gXd9GqyF+XMlurRwYUwLNg0Ahq3DW5c7GO9gYoRVKX9A0BUkxGQHW5ZcnzV51rsmSPWAKq690Mb2iu3xcusnStwnOrqIgfw5006LwZLXhXMedYYwmuh69u/M1QtFZWP7mnXQLP6shJmMTy/8GwjTImSo/RdZnQfqXvGBkLQaKuJoVIyw1cEAUSTgoCeZxk+IGtPQsylY/mrAjaRJ/9VBvTvRNK2CbMNwMWqzqfpENAOOv0vwFhhOwl5b5sZAvEblPx3+qBx6Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(10070799003)(23010399003)(366016)(22082099003)(18002099003)(3023799007)(921020)(11063799006)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0dQL0w0aWJjekNibWlZQjV1U3RuNGw1ZmNwYmJUUVVLc2NlUXlsWDdORUxs?=
 =?utf-8?B?S1ZXeFFoOE9vSHRIOFRNVnZvL1phRU5ISkxBUnRHQlRiSkFVWFJTdnRFOE5n?=
 =?utf-8?B?UFc4QnM4c1NTcExONGJacW01MWZrQWNwY2lJNDdLNm93SVNpUUFrcDB4Zklv?=
 =?utf-8?B?bTh1WjdsNXRtWlVWS1pSaWhqc2xpZENIbmlYdDFEWnBRbmJzM1h5akc5bXIy?=
 =?utf-8?B?aFlQSmFWWVJLTVZ4TnF6U3l0cjEyNnZWaEY2S3BhZjdSVVplOU40eWxwNWNj?=
 =?utf-8?B?ZlA3S09qYkIxWHMxa3htRjluOHJPeVBoRlVCMW1pYlIreVVlT0lneTdtNVpn?=
 =?utf-8?B?NTJPbWxLUWV0RSthRzU0WlRZeit5bGpoazI1dWR5a0VVT0YzaUxURjNvaGJZ?=
 =?utf-8?B?Y1FhaWw0L09zb2I0VG01bVE4UkF0M2FGNm5sTkk2MEt3a2xmNDU3d2U5SSs2?=
 =?utf-8?B?Sk5ZWHdvRENwaCswY1I2Q3dMQWRwamVXL3BoUnFPNmcydEFJbUErSzF6VHhR?=
 =?utf-8?B?eDNEVEc2dVFLV3hHTnBCQ1pRMlhqOWlKMU5FQ0I4UlA5OTFrZVp1V2FqdWRa?=
 =?utf-8?B?bm1xYjhrYkZDc2t4ZFdiS0V3SDBwS0RTU0tlbjN4Unc2N3piVk8zb0YxcG04?=
 =?utf-8?B?cnFYbGljSHA2allPT0R3UUJEUlU4SlpROXFxcmhvQjFDQUFsQjdFemdrbllv?=
 =?utf-8?B?VUFuUjVmM2d2Y3cwdEszT1lENnQ4aHFOSWlNKzREQWxRbWVyem1jalFvZzdX?=
 =?utf-8?B?eVZ1d0YxaXFYYXR5TXFQMzRZbzFPRjNSeFV6NEZoclFRWFJXbnJMQlpBVjJk?=
 =?utf-8?B?QUppQXlyNENPSVp6dS8rd1Zvc0VybmlxaGVNN0RoTGVvV1pGY3h1WlNuNmhM?=
 =?utf-8?B?dXlrSFBxcU9OOXpmT2RyWHdHMDZLUitkTGlZUzRnTS84VEd0aWpDZUp0UCtI?=
 =?utf-8?B?L0d2aUh1SUc4RXN4TnhFdVgrYmx5d3kyNWpVNWVHbzJtVEZMQWR2L241RFlP?=
 =?utf-8?B?THRaNFcwVDJwbEM4U29MU0VaNGFjb0lWWU1INmgvOFdIL1poWWpuemFRdThF?=
 =?utf-8?B?L3VFN3NNVzRiRFVpZ3RobFVaOTFJejVjaEo0WnZuSWlrNlJ0VGVhR1BvSDhY?=
 =?utf-8?B?bVROLy85Q01BUmtKM0Q0YVE3SVdpQUJZVHZ2WHZLdDFsMUh3aThNSGxjRUZZ?=
 =?utf-8?B?S21sTXVqaEVxMjR5ZklEK25JSFI1S2lQaWNmZFlleGtYSnIxRjBiaitpeUNy?=
 =?utf-8?B?S2lDQ0NxSlloL29lSC8vSmkwUS9nMHFSdzB2dkdKTW1VVG5qNjJRSzl1ZkpE?=
 =?utf-8?B?ZDZnTkJFSXJzNkxkajIwdTB2ZnNSK29DTGZST2Y1dDJDMkM4ZzBJV25aUU9J?=
 =?utf-8?B?MHZ4T056OTRKTlNVam1veWtxNkdiZ09oSlBwOHU0MFEwZHEra0hrdW5Fc1Er?=
 =?utf-8?B?c1BlSGdqVE1meEZ3V01LOFI1QlVJVVNnYUUraDhQeWhkb3hXYStNdlBham1U?=
 =?utf-8?B?MWlRLzBGSTAvZ3NpWlZFeC9oWlBvRlBqb3NlWVBhcjdsTEhwVjNMT1J5b01Q?=
 =?utf-8?B?b1I0Szg5Zkp4cVE0QTFiL2pyc0Vmd1dZVEtmSGFQc3dmcC90dWhVbzN4cnBo?=
 =?utf-8?B?NGkzTDdKM2lBZ1VxQU9TWXQwSUlQK1hUcHhmd2dad1FSNy84R1duVFlWOTlS?=
 =?utf-8?B?Yndrb2VSdFhXQVFoQ2JzZXRuNGY0UTFSM2NKZWJUakhOWVUvNE9rbXR1VTZQ?=
 =?utf-8?B?TGtQQ3lZQVVBWkNxekZmSy9NZjFtWmUwZXJ3bWhNcHZ3eDFPc1AwNTlKYStB?=
 =?utf-8?B?dDVIZTkrYWgyZVpCV3RvWUhoa3cxdVVjcVNkckIydmtLK2xta0UwZERGbWNY?=
 =?utf-8?B?eWpHWHFORklYOUR5VTl5TlNMUDU3Q3B0bWw5ZVl3cDFFSDFORk5vR3BoVzB1?=
 =?utf-8?B?OERYcUIvNkVwMzNUQ1hudmtJb09jNUFaQUFCRXR3S05Qc1F2ZXN6Zm1yMzRG?=
 =?utf-8?B?bXpNbnkxZ3pSNUYzeFB5VXJoWHN4OG9kcU9HemdwK3dvakErZUNQKy92TlJE?=
 =?utf-8?B?WDZNc3FtZGFZK3ZEWmNCYng5MWF1dFpOejJkaVZlbzJiYTg2T0RSRkJBbEd5?=
 =?utf-8?B?S3JxTUxPTjB4emJrUzhmT2RXWnZaWVRRQVV2TFNZaE0vWHU4YXlzMTlkRWx6?=
 =?utf-8?B?bUpBZDBuQitzT21FZ2taNE9ZMkMvR1hlNGh4dXdKZmtCYXRuYmVMM1RzWEZ5?=
 =?utf-8?B?UkhwS3MzdnFjTnRTWkp1YmpGYXpNdm5TbHRaTnFoSndMUFZaeGl4RlRBcitF?=
 =?utf-8?B?c0hkM096aW1hK0wyVkx1cDRBc3h4WTF0aDlMVjVaWWxxRGpuOXZVemlLc0VB?=
 =?utf-8?Q?RTWZYtkjmqaAtpr/5FpucYfGzvhV/Gusn78agUWWAQ9gF?=
X-MS-Exchange-AntiSpam-MessageData-1: LAwnu5LtZpwyHQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30e7c272-cfc6-4741-5bb1-08df4f7b0787
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:16:33.7529 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 21+3F5bYHe1Ox9/Ebt2BLwPwqUaBimKHSI0AYuXtKMTQ0GGPTC8BHb2SeCW/Nh2G+HLHdOfZ/VSQXz+7ePa1Sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4293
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

Open RM sends the PCI location of the GPU to GSP-RM as one word, which
gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
number in bits 15:8 and the device number in bits 7:0.

Nova-core's system-info command sends the PCI device ID in that word
instead: the bus number, the device number and the function number, with
no domain. The two words are equal only for a GPU at device 0, function
0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
else.

Send the domain, the bus number and the device number instead, in the
layout that Open RM uses.

Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index dd658c5fa429..76f8d4a75562 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -89,7 +89,7 @@ pub(crate) fn init<'a>(
             gpuPhysAddr: dev.resource_start(0)?,
             gpuPhysFbAddr: dev.resource_start(1)?,
             gpuPhysInstAddr: dev.resource_start(3)?,
-            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
+            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
@@ -378,6 +378,34 @@ struct GspInitRequest {
     }
 }
 
+bitfield! {
+    /// A GPU's PCI location as GSP-RM reads it.
+    ///
+    /// The function is omitted on purpose.
+    struct DomainBusDevice(u64) {
+        /// PCI domain number.
+        63:32 domain;
+        /// PCI bus number.
+        15:8 bus;
+        /// PCI device number.
+        ///
+        /// Note: this field is larger than the equivalent one in [`pci::Bdf`]. This follows OpenRM.
+        7:0 device;
+    }
+}
+
+impl DomainBusDevice {
+    /// Returns the PCI location of `dev`.
+    fn new(dev: &pci::Device<device::Bound>) -> Self {
+        let dev_id = dev.dev_id();
+
+        Self::zeroed()
+            .with_domain(dev.domain_nr())
+            .with_bus(u8::from(dev_id.bus()))
+            .with_device(u8::from(dev_id.device()))
+    }
+}
+
 // Decode:
 
 // Should decode with UnknownKeyPolicy::Ignore.

-- 
2.56.1

