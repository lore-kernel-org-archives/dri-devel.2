Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13F5606CE3D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Rzvo/X4G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16FDE112845;
	Thu,  3 Dec 2026 12:10:30 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B4A210E6DF
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:10:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uA4fsvvcJXX5+ALdjSzpqxRodhE/iSf1MGeFwJgpzRJ0+geErAETigLHS1YgEt+Mc/1pkOKafIddSxMZu4bKphenwV9hVqqKNUIRS/n/i2T9GDfsTHRxnHlsOPZrqz1AJfrGWF4OKsp8Ktz9vsU7sLCxipkx2vl99w6+j7FfuquCRL5IhVau9B+mOK6oWhv2dPImmSjkEYqLC13g5QrTU10RuWF62I/AE0Wt0XHVSeOC873DNzkHEbm9ylp8iHvKxPy6zphHQoipEdN03NUTBsE1Gx9Twm3IPnYoW8ZLEYQIw06pXIPDhUwahZC7sXuMglC4wDU7/H4fV+46MP11Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LXwSkp9EsGdbAjglHDMJSHXCboobRmqbdDNohvsCp2Y=;
 b=p9J1FMwyZyXpEk7yBR5J681orH82WnAht7KszUG/cpMJJOz9SqwCFpnzIduFYrN+S1lj57cpuh0R5AJRXLNksc0WeIz1ZV1K4itPdfPfMkW/e2l5mgMonoKHYGoST+0Pzjh+3Q2oTtgkp9plIMz1/Hx9GiqKiaDVNtu7rVhFMaGJoYldYFP3RwpKpsBXe2HLEwavpLMSgzvswqZSz6TxIDMyb9fMV2aQDzqPcC3pmG7vny/hDExFFvryQaKSbfiZ5sBYLotfZj0XEQTG4LbIhEMwDYaXOB3JZMqOrMDenqlModk+WbMPUyPzomdv2MSAJt0K0yyuaJWbshhGSuET3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LXwSkp9EsGdbAjglHDMJSHXCboobRmqbdDNohvsCp2Y=;
 b=Rzvo/X4GHcX4EORXnvjMiTPiU/vIZblB0wFRl8mge32V9/kKSFK1Xk8YoYJ9EmfX5cd88FYS4BH8bYBuuMlqFV8fo2gGJYn7eFOcTo97Mqk1p5dNIoPu9jra+OS6qtvWS37q91gkfSjyt9VSYDylf46epivBThz3P637jD692TkN3Un1hKpWPFYqKp4VDsNo4QUcmdMa/Ly+rAo8fnz1f/d2gCa9MzDBjzeD6BYUkaTkbsl5M7tMEmCLXkE9kat8oqqZSBK+SGLGL3u/dMRbObA7lXNzIdto7SyuWLR1jVDV0Ur6ommoOoziMRvptt3XRYF/o0KQZoRgn8YIMHW24g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:10:04 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:10:04 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:26 +0900
Subject: [PATCH 09/15] gpu: nova-core: gsp: drain the message queue while
 waiting for GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-9-b1463ec6dae2@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0157.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:383::12) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 92505e9a-65d1-4e66-f3a1-08df51365ce6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|5023799004|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 9tk//amapaG4WsuPg3kxVSk1E1iGM6V0muVhd5nTWMFQ7lw2mKD6rM8eR4M5+edyeYw4xyf+L7uQoC26WpOM8JGGOHeQZFoBLIR/s3zpKNHo1FiERaUEqjrvOgzzFMCwoN/PURmvAXNHqQ4NwZeomEyYqFUkC9XdBkFwVwCoSj/TO2rkYKA/Qemwd6bD3QJs6cFPTPfrF2g1jAqo+XtMFhkG++rimd31A8MgKyfkE70pJHMQ3193j7xW1h7nasORd4SQNEziQvUyue1HK33kAZKILW0kYT8qTLzV9rPi3rm9x+bqIfnlDN2ais8p5R08Um74wNvUiIYVDBiVX76zGh+Q91fa423oRbUDlUI/Xu2dHy/edoWFrzwhdg5MU2aGAjfzWegsPBy6JZovBZMoneGINCYpv2AW/qxH+0XacUmDeJxSO9+pSq9vJF9nQD+Kzxd4LCp6ExAhY5FF3NkKgLtbWs0ZU3IrysN3vHJBEuUarBZ+SQFm5mPzV1dMCBznpeIapwp0aQrVD9mXqeN8ST+vSx3y5B5KK8KbVh5iYlmCL+tEXErU7CfFYo6UbE7F4yd3C8+kaHqsWGJoPGx46EOf25gDk+fFdGoB2ENZu/+EVD6AT5+ufsmkfIkcyHTSyESddAgFOsmS5uySv98GL7S5Ksrboy5nqiJcvIJIwntVJcz0WvYGcwN/5NpIod0zkHRkFteF/Xtsq7kiM/xI3A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(5023799004)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnpwakx2RVNOdGlFME9qaVpwdDhZTXhLazY4VlJrWkUrTm02MVZvM091a05a?=
 =?utf-8?B?c0RkTkdkMEUxakNGYXFUSExwcFFXcHJRN3loeWUyam1vMlp5dTdraXRCQUtV?=
 =?utf-8?B?SlZZWWZvUTZiWXArU2s0c1FQM1czVkNaNFh2amF4cFo0OVMwTHpuWng5YnF6?=
 =?utf-8?B?Yjk2N3gxSlhtMnZyZ3k5Y3NvTGJUWFdQMHVqRmdwQUVHR2RrODE0c2VFN09Y?=
 =?utf-8?B?UlI3WUZheVhUazJxZjdNMkNlMTlhSzFjRzF3SW5BU2pxMCt5SlQxN2pldjNs?=
 =?utf-8?B?QUlMbzgxc1pXdVhaVTcwNDJWNEh0a3lTZTQyS0Jnd2VtL1lOcnVYQmNJU09T?=
 =?utf-8?B?OCtRb3Z0NDNmOExRN3FKOWphNHN3bnMwQjA3MWlJdGFYNzZGSk4zZG1vUmhs?=
 =?utf-8?B?aFFHK1hqWUtTQzhlZ25Pd2lvNmp6dG5jek9Xdk15a0pnMk9IaTZVd0tMWXd6?=
 =?utf-8?B?MHBNemw5d3lVMGo5eHlISzlYTkU4amZDVFFhS2s1WVZ5NkhmbzJCRHgzbTVH?=
 =?utf-8?B?Qnp1YWtXVGh1RllNT09ON2JRRkFpYkwwenVBcm5iWFNqMFAzc2ZqRXJiUFJ1?=
 =?utf-8?B?SHhXR01ZOE0wM0hzc0tLWjhvOW5jTnl1VzRibUhnd09MSzdPTTV5U2tUeUJZ?=
 =?utf-8?B?RFVDMTh4WVFsWmdCYWdBZkdlRzZDanVTL3hUdG5wQVQ3WWV5a1R5UThFRnJh?=
 =?utf-8?B?N0NqQ0lZWGNlTzQzYXFTeEZDUFFWQkh3NXg2UlFqQjlKS1c3SE1jWW1Pd2NU?=
 =?utf-8?B?NlhoSWZHTzRZVDZMWDZ2WkxtUFlPRjgraDBHbGpKdnZuTmxMYUZXNE1UNDNU?=
 =?utf-8?B?Y1FZLy9LQW9RZGN4b2hnZkFLNGd0d0E1aEJlYldVdXNGdkVoVlBhVGNZeVE0?=
 =?utf-8?B?MHRaRFFSbUZoRWkybFMxRFNsUG5QaUdTekNjN29tM3lycGFSenJiamVBS2Rk?=
 =?utf-8?B?NmlDK0xwaVgyV3p4UkNORzVNdllyemZ4TVh5Mi9JdUd1elAwQVROUE50d2NG?=
 =?utf-8?B?NHVTc29aMFc5UWVGYWVGajNkN2hnOGt0ZHpLTVIzRGMva0Z3aU9rd3pxaFpj?=
 =?utf-8?B?eXh6VE1BZlFWNVIzd1BOYkkxTjlFSDhSY2FhQUFHNURMbkx0RSt3aDludkhK?=
 =?utf-8?B?a3c2MHordllHeVNIL1BuMnRFanBYczhqdGNacHFNM0xaa3pXSVRSRnp5QWxG?=
 =?utf-8?B?UGpnUTRIVGJUUS9BVlhXWTNEVTlrR0RoLzJxWXBiUVh6bm1aMFc1VjBHWWc3?=
 =?utf-8?B?cmI4OUxjSktkS05OOENwZnQwalBheDJSWkk4N0lwVG04KzYvb29LbXpDN0NP?=
 =?utf-8?B?Ri9aNXh3N3hGeGFYNzNkMG9WT2pidlQ2TDhpOUh0d3Z6SVFRZmsrVlBSckdO?=
 =?utf-8?B?eDA2Rml0aVJnWlpCL2lIWWxxTXhhWWZIMFdLNGV3ZFJBNTBOcmdEVU1QSjRp?=
 =?utf-8?B?SEE3REVpakY3S1BYTkNYa09nTjlCQWs2OVJZRFhCY0V5YzZVNGJrZ2tvSTdk?=
 =?utf-8?B?MHFEd2k4OHowS2haSndYZkZLc0F1bTlTWHVSTHNlQlg5dEpIaG5tcExod0pm?=
 =?utf-8?B?MGpqaW1jQkVERzh6NDJXTlJJSnA5TWFTODRmN1FJV1VidFBReUtkL1pxM0ND?=
 =?utf-8?B?N3RyRWdySjIyVlREbDZoNlBGdkpOY1ZDOVV4Y0oybStJU3RGMlZORHNXblZ3?=
 =?utf-8?B?NEUxeWgwQmJHM3hUQk5kM1kwaUlMT0ZrSXVrYnRvV04ydkIrU1I3MEpQd3ZJ?=
 =?utf-8?B?VWZ1MnFodXJSTTh0bjJWRENGRjFCWVVxZkV0eWJwUTJ2aitwdXJ1NW81TjZ0?=
 =?utf-8?B?VFRpSHVkbGFVSkdYRVBEajU4SElxYnc4Q1FlZmVSdnFtdjN5UHVKNUR1dnV3?=
 =?utf-8?B?LzJHcjFNVXVEN0RNQUF1MjROdlYzMVJMNnF0c1E2a2x4aWM2aVNxY2NWOXdS?=
 =?utf-8?B?dTdRc1dZa21kdnlZUWN0NkNFdjVvbVU0UEdmNHFsM0ZPMmQ5ZUQwanJNa05C?=
 =?utf-8?B?dmNoVlFhZ0NoM2tlYXJyYXU4OTFhREZqWEFzNzZZVGJLTGtyVC85aDlORUI5?=
 =?utf-8?B?aDFQMFVzUnlYTkpxRVh0OFFCdEt4OFlvVHNGTm80UTU2ODlFTU9vZ2t0TmRR?=
 =?utf-8?B?MFNWYW1QQ3hYYW1QcEJLenIyWGdJL0FCYzJwaFBydVlMUzBFMTBobXB4SkU5?=
 =?utf-8?B?TTdBeFlDQ0ZOUG00M2poTnA2bkt3UFB5cCtBM2dGTVJMbTJrS3d2ZXJNUFg2?=
 =?utf-8?B?MkN1Rjcyb01MWGtTSWQ4ekhueEJFY0lkeDFySmVBdHVpTk1FR0R0R0pSbmdB?=
 =?utf-8?B?ZmdMcXhsOG1VOGZPdlJ5dHUwSUhIY0R1ejA1STZHdEVTWmpxTElTMnlaNzR2?=
 =?utf-8?Q?SAP+7V23qLPNkR5zedV3S9MrEXtdDJeYlPEJ505DXZ5ke?=
X-MS-Exchange-AntiSpam-MessageData-1: RTQuJJ3Mcu9k9w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92505e9a-65d1-4e66-f3a1-08df51365ce6
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:10:04.1345 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C3AdB28TF1czgi9HazOux26byHLYG3ZUIrJo8ThzO9b3U5SUsigK//82psI3kEFXbZTkV2DtjkeeceBaz5wlzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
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

Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
GSP-RM posts messages while tearing down. Because the GSP event
interrupt is already unregistered before unload(), nothing drains the
queue during the wait for the RISC-V core to suspend.

Drain the message queue on each poll iteration of shutdown_gsp(). On
r570, drain() returns immediately when no message is pending and
consumes any trailing events posted after the UnloadingGuestDriver
reply.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/boot.rs | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 2904f1ac7459..fb474e5984a8 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -106,8 +106,19 @@ fn shutdown_gsp(
         // Command to shut the GSP down.
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
 
-        // Wait until GSP signals it is suspended.
-        gsp_falcon.wait_for_processor_suspend()
+        // Wait until GSP signals it is suspended. GSP-RM posts messages while it suspends, and the
+        // GSP event interrupt is already freed, so this poll drains them.
+        read_poll_timeout(
+            || {
+                cmdq.drain()?;
+
+                Ok(gsp_falcon.is_processor_suspended())
+            },
+            |suspended| *suspended,
+            Delta::from_millis(10),
+            Delta::from_secs(5),
+        )
+        .map(|_| ())
     }
 
     /// Attempts to unload the GSP firmware.

-- 
2.56.1

