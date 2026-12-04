Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6D9606A334
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Lgxn+wf+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E74D410E11E;
	Fri,  4 Dec 2026 04:33:34 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013016.outbound.protection.outlook.com
 [40.93.196.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F304010E04C;
 Fri,  4 Dec 2026 04:33:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W4hyYF4i5coiVDAEuPwj/aCRqNbtsxhNy9JHDrQluIDJeS45nrPOUBrvOf+f6v7E3J5MlxvBivXHEEyHmcpS7xyNcJcEyCzAGGHR24eM9xm+KjaOhK+zBl1yLa1LbFmXdFKzlD8dZJcblRJzelSgIobg1AdLNkKX1oNdEeyIASIOrvXVpWzDE0Yc8Fh39PPzilOhGDDdhadmD9O6Z8IKH2NOYLsAqE+huE1OZi42WRps7T9Vs+7OGc1bx0CrA4mx5/L11eQJ+Oq6IDw+8Ptk2TS1+RuWlg7oJUrxESYlJ4pBkqbrOlBBUlHk267NwAuyef0iUFW+NpWyCCGMYq44vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rwoUlTAvIFwxCjD6Fx356KJz7aWh/XlEYQrJXv9IFto=;
 b=DUSn26qVRiAVeLXJxcsbultIRWhx7eOjD7OsW0scqWd52M2Dxl5m15sdqe2UfL/y56LawBgnQctK1OyIZI3X7A3MmawgtbWhBC5QEawwtxh/WpbuwVHqjnnlR6V4eTbDApZZsu8AvYSdYowh6BHdKwthvwXNA0DM0pZ5AD8u9jZN5CkdueQmjukYuMbUrhRa+kcAvIXxgiQ+UVitZhQtsD04TOYw2ZykYEwFrhO1AxxZJfAroxITTMyKQ5mbngX9ymYmqeAozg1H2bxm/1IgueIHR8ZnBOE8kd8p/16IiehWwoP276zInUQcL9QRdqxs6m/2TWalVGvDJsqJ1/90KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rwoUlTAvIFwxCjD6Fx356KJz7aWh/XlEYQrJXv9IFto=;
 b=Lgxn+wf+R/d0lFjZKjQTjloaBaD5K8OHUoEEYqYJl8/p3B7FozrTYRtFsTspkF4bt40Q5eYq51kefq5jwh3llTLuRWurEzUl2kvM8QgsVtZTYo8QpV9DQNZ3Ac/0UrEPwvjvAPslRnqieGU0XgwydpkRmzxsnhCKaeTqMiJV5Ku+/7FppxijphXvpAgnVRph3tNxu90HoY3xEHwKgrJd877JBBnUM576jYbisS+gLzFqWhHQlneWTJMrZV7+O0RZav4rWd2/oF8HPVIM2QKmLGxy46vmHJLVjqOEwQFMDX5t6L4V2SHNx+3JBOsef6Cm78ihzZASNucttDPRT6XUBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:33:23 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:33:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:33:19 +0900
Message-Id: <DNBO1S1E1492.31ZNAOWG9Q72U@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 09/15] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-9-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-9-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCP286CA0373.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 95938b4d-3878-40d4-8973-08df51bfbb14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: V2CumRBnj9y7y1cmmlCm2FYA1lgmPzaqpShJzYJDD0mLGjAT+BmHGi/PPkwcTMLoea8fCtCfgtDM9gFq3F97tD3Cx13u0VPT+VYItaPca40MHaoyQLonQFYQ2jq1HSdeR1o7Ni/nDtfCo8yqwlIrGyyeJOOlmNd8OmsNcELOzfW4LPVtV+zK3OB74iVpCqF73jnR0hIrb0VqIRuyvI0rgD/vpNsPG55cmMZzH1O3V8lbDnapI1jVTMr2GT70FwfkgHoLEOYO8Ghh5KQLFbG1C0Nxpl2epfz0N0BlFqWmedQ1LGMNb+4AgmhDzp9OX5Bil6diq6MlPIofixX/WhI/obiPod3KStppejfBE4KR6d3RwmUpDWpEPf3lm+zW8/7IypbJQvvfOfR0dGS/aO4PDJu6nKWJ1hoyDVph5MY9mIaOk5ba3nF2z72u6UbRs7tPMzctfGq22IefRYAxKXauTP8Gzljc4pIA3XnXebZ2MD7bxJs3G4X4fG+HAix4Q0qhmhBH7ko/oLr901IdTPMuI9N+nRvs/vzzXZ8dJB6AOX4IFoZGIx6ECEr3sAApveNGaxiGJlvby35I3/0rBq2g2+wH/oUmcx/71HLp/+yKOfTrcqc4h22lb8Gj0rTyvgAaDNMmr9mN3+UOM2xUYiSEC+lxUIAwJylTqM0bPfbYRrDB0l7wDI6yfaOVkHe+aYekcCSThNEQQqznC1efXszwWA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnBRdEI1REcxQXZlVE5xSng2Q3VTTVoyRHBsbDNweWJhSUI4Tlk5dVYxVC8r?=
 =?utf-8?B?VDVsUmdFNDBSN0ZTQ2MwSWZ3bUo5Q2gzL1UzN1RNVm1lM2ZiWUVBbmJXMXln?=
 =?utf-8?B?amFkcHg0QVlOU1ZIQTBKNzd6UFJXTnFLRFBnMzZZYk5vek9GRDZRUnpObG5G?=
 =?utf-8?B?eC9PODNjcitOSzRFeE5YNi9adFRBK0YrdUUzT3RhNFFqZnpZbURMdXY1Q3ZC?=
 =?utf-8?B?ZURpcmRJRFdhLzM1bGxKK0FWZGRVNVZ0YzlBbTdLV1AzeE9mQlRqbEtTQjNH?=
 =?utf-8?B?QnRWUDB0bDVxTnNOWlQwMHJxZmE2NTNVb3Q5UTRVRElwZGtPUGYyRGt5QTYv?=
 =?utf-8?B?ZHExSHJYM1NPMW12Qm05NnRRSDRUUi9kbU9hQldkYUxER2NOQkVtNFBUc3p6?=
 =?utf-8?B?bWNHSlBRNVNQTDZ3WjJTV1BVMTVVb1llS3JwT1lidEhINUljMVl2UGw2aHIv?=
 =?utf-8?B?eHp0dklLcHYrd1MyK1F5WXZLNjJnYlZWYWpLWjRSblNrc0lrUDlpUmM3cGlk?=
 =?utf-8?B?VksvckczVE9ONHZpQmpnMGE2ZWlBQ2RIMjVJMUl6UmdibzNVck1YU3poUUNK?=
 =?utf-8?B?YUFzL1pYSTFJWDlRSW1zN3JLSEtTTUlOREFsbU5teEJSQ0t0NVM0WS9qSmI2?=
 =?utf-8?B?MmtQZVowSzVyTk9GVldOUlU2L2FCbEFqc0tJS042QkRKeDI5TDhVd3J6b1h4?=
 =?utf-8?B?cU0vTWMrY29XWllubFFacy9teE1jL3J6SURydHRYYlhUc3hsVTQ4ZVJwbXlr?=
 =?utf-8?B?TGFrUDRmUkJacU1mZFBCeFFYeVlPSTFEOVdUamtjTTJ3aUEvL0krK0NsZGs0?=
 =?utf-8?B?OVZFcTg0a09PQkQ1ZVd6c0xRby9sSkR1d2NIWHZ4QmwwYmNldFo2K0FXMm5T?=
 =?utf-8?B?eDIveGZ3SHNlYUo1TXBWa0xtK2hnQUdselRqMlRvVEdjanpBazVucERLc3Y4?=
 =?utf-8?B?MVoyR04xRFlxcmt5S1E5SjF6V3lja2JNcXc5NmhBOXdPdllVOXRoQkFsTWdW?=
 =?utf-8?B?VjBKaWZrc0dFWTR5RDdsZU1vRzVDM1hJdTUxdEZRaHU3dlQ5dFR0THBKcGFS?=
 =?utf-8?B?REgwQmwxR0pycE1BWjFkZmQ4UXlrZTIzMlZxMDdYTStOajdQNTkwWW5Sa2k5?=
 =?utf-8?B?Q1pyQnByTFZwRVpUcHZKTkYxVm8vZ3V3d3pNUzdKQXhEVi9VY1Z3aU9IK3Uw?=
 =?utf-8?B?dWpMQm9sdXZYeVhDbmsrVzdmN0Uvd2VEalZjNjBGMUw0N2FKdTNJSEhsNGE5?=
 =?utf-8?B?d2Q2VzE0MFQwaGE4ejJITWhxeTM2Zk82UVEyNGVRZjM1eGJFM2hIUEkrWllC?=
 =?utf-8?B?NEh4ODFkZ2JtUm5kcVlWZDhpQUZUVzhMOVVRckxlaHJIQmhjTjhQU3RSbnNF?=
 =?utf-8?B?OE1IWklyQXNHKzhUNlNRUyt4TDFQc0dLWFNOdG1UTGNKbUxmbm1kc1dsMTg2?=
 =?utf-8?B?ZnNycTZ4QnNLVWJ1TlFCNGtJOVpMYVplam96V2kvYnpmNjladURXSDR3T3hl?=
 =?utf-8?B?Nmw1d1RxREt6eVZCMzJwQ2V2TnBodXcyYTMzOHFXenprUHo4djArbGZYbGpG?=
 =?utf-8?B?NzV1Sk50ellvRWFXSUJzbzVZSmRyL0Rkcm1wSWwvdUhJQ1g3Rjg0QWlXWUls?=
 =?utf-8?B?QTI5QXc0V0U4OFZ6U09mMThDaEp1dEIvZWxJSnBrd2YxejRRVmxxTEJQR2c2?=
 =?utf-8?B?MXVEQ3Y2d0tDV3pieFljdnFZZTViUkRpUTFnTWt4QUJWQlFHYVhsYU1OMXI1?=
 =?utf-8?B?aHRmQTdhcUZkTFZERWs3VVZLT2lVSlJkZFQ4RCtOcTdOT2hMVTdIRVltOCtr?=
 =?utf-8?B?Rm54Wk11bmNhUWJyZ0ZhWHAxU25HdnlGT0VLV2gvbkVIekhLaHk5VTg3OFRB?=
 =?utf-8?B?WVNwQk9wTEo5RHNpUkdVT2F0dFFrcDhFZFJkNTk3YWdwVnp6MjV0WGRRZk93?=
 =?utf-8?B?YlU5b1p1T05SUTZ0TDV5UTV2M2FvZDkyQ2VvTllISGlQdmVlRjhILzNKdVky?=
 =?utf-8?B?bE45eC9KSmtVd1ZZbWhoNFgzZDhKUTNlaXNaSDF1ZE93UlRKc0FjTkZZZERQ?=
 =?utf-8?B?ZWFYUG1wdEsvQUJuME5rS25NOW5zL2k3ZHcyUzN5R3BoYVU1OE5kRUQ1T0Rn?=
 =?utf-8?B?SHg3QlZuaWNSRmllaXVoMW1ndDlLN205MDZNbk9kS1Ywd3UyRUoxMktiYXUw?=
 =?utf-8?B?ek95TDcrRytuNmw0YlVwOG4zZjhXbmFIei9MMTRCZHZMVE8wNmJJOTYrclNL?=
 =?utf-8?B?clJseWV4VVpqMUV5QS9EVEt1dlNucWZwZWdaZFMyVHN0NHFFWDRZTlFLcVZO?=
 =?utf-8?B?T2xXQWkwMDlmVjN2TmViTkg2dFV4bUgvZXBMYUNHY3pDZjloaTNWNHJUamRU?=
 =?utf-8?Q?7Fb8swY4oUTHc9/Byuz/Hy5rhZ2n9HMQ1eStKCycJktDU?=
X-MS-Exchange-AntiSpam-MessageData-1: l7459EoK6ZzwQw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95938b4d-3878-40d4-8973-08df51bfbb14
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:33:23.1079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q+ZlF5WTaWUDwgBc1f4h4VcHhioI8Xlr69fL0+Cw7GAWv8sXu1Ll7LOBQ/ZJj8YGG74DX7so3s3AQaeP7qoWhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
> it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
> GSP-RM posts messages while tearing down. Because the GSP event
> interrupt is already unregistered before unload(), nothing drains the
> queue during the wait for the RISC-V core to suspend.
>
> Drain the message queue on each poll iteration of shutdown_gsp(). On
> r570, drain() returns immediately when no message is pending and
> consumes any trailing events posted after the UnloadingGuestDriver
> reply.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/boot.rs | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 2904f1ac7459..fb474e5984a8 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -106,8 +106,19 @@ fn shutdown_gsp(
>          // Command to shut the GSP down.
>          cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(m=
ode))?;
> =20
> -        // Wait until GSP signals it is suspended.
> -        gsp_falcon.wait_for_processor_suspend()
> +        // Wait until GSP signals it is suspended. GSP-RM posts messages=
 while it suspends, and the
> +        // GSP event interrupt is already freed, so this poll drains the=
m.
> +        read_poll_timeout(
> +            || {
> +                cmdq.drain()?;

not for this patch, but we might consider adding a timeout to drain() to
handle a misbehaving firmware or something

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
