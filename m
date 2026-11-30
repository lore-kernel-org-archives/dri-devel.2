Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E804606A333
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=a6M4mxJJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0725510E541;
	Mon, 30 Nov 2026 13:16:03 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021109.outbound.protection.outlook.com [52.101.95.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 414B410E8B9
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:15:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9W53dpqfOLwmMmavkUYMsvdMPtDAUN9krPoWRBezQVWcNx80kSarWZp+78rSZN+zVaIC/FR0qXzujVzodwNB5wrkgSmTmy+KBC+irG7rStwggsMbpF5ooJWedL5L92Ff1+vMOdvjTljtDrmU3AU3Uzjv8qtJw1KkqzyxmxJxon2NA0HhzgHHw5IKkaaEY4soYdUBaGb3wT9ZtMYU8ZGBzeM52NTpwtNoOPF/B/+REfgahfqW7c2PdHL++bifMk6MfK2JSxELEYvFoNKsemJKGSxWk2+UVh/WVxKADtZHddYLp+9QuYh2J4p7c61IorJ6TPhRuRo14tsiF6AL6PQxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l9Hj70TR3dg73cwdCEgShAVMasV2Am03+jwpUwULCX4=;
 b=gBS+wA0oiXyD6HbCfTg35G8Z+h+N4eN+lPa6XkGkTOZs0trv7j8FpxUWkH3kTuAiU5yrFmfZkaLn30eE7u7MF6lr1qV4sU0p+C6Pj3YJs+6JvJzZuHpUGvYpyDXk/+VlMqcTkadNmv6DEDAi+mfJ3Xzimt5BO+OiNHR1Jb729jSxCqXN2GKBCh28+jhdyYje/lrAZgIJ045OvoIq7i5AyHRG8OINEN+OhMKa7EVA1c/OH+Cb1EvBDhrIp7J+UZcZkgap+JzV4e0bYu3E1yQ59VFzJdjUxcrD3ZJ8W5qBPgXg4J4U1eUofUwmiHY/lutK0YZWkS8/LtGHSa5SAhs/dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l9Hj70TR3dg73cwdCEgShAVMasV2Am03+jwpUwULCX4=;
 b=a6M4mxJJs3XNCam4/1CJKYOZMzfltVNbkmImlmnHfdLHrzy7oJHG/T/QfQ3TIWdGc4FyPr0ZHnlJZQd5o5J0SECLY+lJS4RYwy4G32O44xgzEq54RKOm+WHdlYx140wyPNUhHjVMxOLLKrqpKpDOL7m7v18hHCaTfIVCqCFhyLY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB7819.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:213::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:15:50 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 13:15:50 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 13:15:49 +0000
Message-Id: <DN8KNNO02144.2THNNXT8PHD31@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Alice Ryhl"
 <aliceryhl@google.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
X-Mailer: aerc 0.22.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
In-Reply-To: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
X-ClientProxiedBy: LO6P123CA0010.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::14) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB7819:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d5c9ecf-7220-4186-12ef-08df4ee40e0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|7416014|10067099003|56012099006|261026121527099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: p1RiYw1tZknnno9jh290Ng6gZ0Qg8ce4ipMpjpETQZ9dhG7ltO4Ei0ez03NcacXxsh9C4jOtAY/0rslbQXjQWexMWyjWh8VgeH2fhGST+IzeF175GSPXCi7JuVQS4HX4p9iH6fbTB5M88j943OQfP7p3mxMSBRznnPB0rmXBcykv4+jAdzcDencTjWNi5HihSkLJ6pXrhTt35GCm8SaefFANLSrSx1pf4o+RDioRWj7AIAZzeOffoB5hE4MVHcUE/tguONT1hgcbIa4nyPdGBpiDQfXkANb+vxm+eTQpmRiMdfSQiwbs+kUyJujr6JYTq89cv93+72vTtcQxDzWEKvQalnXMdMuIT73ZY6gNMnalp2Kz1B4BxqMQ4Rqg9eQu5EWF/TazG0AUFjfC6Ev5QYQ1peKmceoiXRBWGKMoF8yd7KDaSItbrdZqcOR0mWV2c5Fy1ACoEeNYwOJ7Bx8hT/3IuxnCVMoedjDM8jzbLQk6BdkAvXGZVsTxTnea87UilvsRucyqjZFG5gXoUiCjfGFYgHFQopBNFqvKbyQeNUyS0y1B8hcqJumQp2KJJPIV4uv1eI7Sbs3m9C+mwkI+//FDKO56CtN++HAcKjkkyhKZPWQ/wPtyUqjNjlGWbDBgC8kt3Qhk0UpWf1RgWrX675j//7pC/aP2dNtOOZ4n3LA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WXBYek1mR2hZNUFYcDFYZkZSb3IrVVpBbGFrdXNFRndRQTYzTmpJV0JzaElN?=
 =?utf-8?B?NnJueUgyMGo0RjJzZkZNUmU0NzZ1eWd4czZTTmxoRStMckVWRk1HNG84NUJt?=
 =?utf-8?B?UWMrVE5pTmJPcEZMQmxWWkZZY0UzcFBOQlo0QUtRZkQzZWszQ2pNZkQ0cjEw?=
 =?utf-8?B?Ui9oTFViaGljckgwVkVKeTJmcm9oUW1mRjh1N2h4aUJFM2dzaGoycFRFWHFR?=
 =?utf-8?B?Q3kzZWlrSmZPdUJoY0RraG5vejFHdjY1U242a3JCUythWmUwcGY4ZkFzTlg5?=
 =?utf-8?B?dkNCREdQakxLZEIyeElYNjBKbmdZdFphVEVDdG0xM3FoeS9NSUJrOHhWdHNp?=
 =?utf-8?B?L0ZlN1NTOWp5Vmd5R2YrRVBQcnUwRnBxUjFtclBTZ0NvMjVwTFQwMzMveWxo?=
 =?utf-8?B?ejBPdjVtUVdkTXJMMWU5cEx3VE84MU41RHF4UFo4b1Qyb1RyV2xBMCtaWnQx?=
 =?utf-8?B?dEltaGxuYkR3REl3OURyV0xlWC9BZUVCeTBpaFdZQXZNeUo4YUJ0VkNJUEpB?=
 =?utf-8?B?NWJocXliQ1B1UWd6L3VjdEZsMEdsK2RMczBtK3FWQXhvN3ZVMS94Y2E1N1dD?=
 =?utf-8?B?YXFMWFRYd2trMGdRNmFpQjdlVE53L0pGeCtVNnQ0ODREbDJ4NG53K2pTaHBD?=
 =?utf-8?B?Z3ZqZ011aDRzdUJ1dHVRWm9jMm1qakFJamtHR3l4czhzeFBWN3VDaG5qMmZF?=
 =?utf-8?B?enRrZWRYa0pPZDUrZ0t4V2FmbGVLSE0yWk1hdHJRNE15QzNOdXFyWDJBaG03?=
 =?utf-8?B?a2p4RUtjVzYydFZsbysrZStKVkMwc05HQ3hJZ1NSR1ZTK1BwckZGcDl3UTI0?=
 =?utf-8?B?Q0JSSGd3ZXczeERiM1pqdkNhamxoYVF2d2ZGN0xQdG16K21iRGdYNGovUTBy?=
 =?utf-8?B?ajJPa0VrWlFQRGpWd1g0a2RQSitZYjU1S09ZYXlab0hSaEVKSEg3b0Y0NU5W?=
 =?utf-8?B?K1FaSGpHcHZYT3RsR2hxSHhHL1NVczdHSGZsS3ZreG9mTDVTK0xMRVRQOFFT?=
 =?utf-8?B?dEVyNGFkaW5KK3AwVEl4M09DQ2dVWi8xREsveXkwRUhZZzBLc3l2dGVNQzBE?=
 =?utf-8?B?T2JPZjZTN1YvZ1dKSEk5Z0ZiNysxN3BqMHJRVWFGMnRrTjd4OHlRQTNOS2du?=
 =?utf-8?B?UVExb09ESXZDS1JEOFhhWjJaMFRQNlBpd25VdFIrWFBic2VkNFRSZDg2L3Vt?=
 =?utf-8?B?YnF0S3RrMGh5WDdoekw4VlJqcEhrdGdUTzdabnRCQTBSbUZHVER0YTJaL3lz?=
 =?utf-8?B?NVEzdGRSWCtBM1lMc0xpUTdya3FzL3R5c0tkcCtaZ3VPTXdlT0ltbHNqdm9r?=
 =?utf-8?B?Z0RzWGtTVVN5QU1FL1VZN1lRVGFrZWdGMkZSOUpLUlNJK2ZUelJqUFd1YWk3?=
 =?utf-8?B?OVdxWWJNSEw5R1ExOU9ZUVpnK1RWbHJOWlg4UXlqa01IZTRTYkU1R0J6QXFT?=
 =?utf-8?B?amcrcXZJaVBBQkk1ZWk5UUNsQ0IwaU9ZZG1uc2Fmbnh1WXdxY3hXUllXNXNR?=
 =?utf-8?B?dU1WWEdON29GdHFQcVVSYkRCaWdDZUwvYnpiZWNJWmpzTFZJNEd3UDhoM0wz?=
 =?utf-8?B?am5vUk55UXZPRVJHTVZpUE9uYmg1dXlhWHNScnJPNEM4SmZyOHNIaWIxSS96?=
 =?utf-8?B?RFJsSk51M1FnMllwSDlIM3FsK25SanJ0L2tHRmdybjFNNDIxSEtzalNxVjNz?=
 =?utf-8?B?cGgwbUVzMWFlRDFLMlBiSDM5T0t3SWVmcndqYnhxenNvUS8wWU0xN1hHZEFp?=
 =?utf-8?B?cXN1RTRpRGNFbU5sVnVPR3hVNm5pNHhDbDFRL3c2Ymd5dm4vWG90eXV4aG80?=
 =?utf-8?B?V1BaNXdrQ2t0ZmhsZjNVYmJKSEhxWStLekZUdGc5RTBVSmsySzNBZzZoVm1Q?=
 =?utf-8?B?RUphRFRQck5XWDAxV2pWMmNmM1U3eC9HM21vWHFVRmpiSGlzMVRlUS8za25z?=
 =?utf-8?B?S2NIOE9oYzU1VmppTHJGN3RnOS9wQU1UOVd5RWdtNVdOSlBSZUJJNElTMkhJ?=
 =?utf-8?B?N1RKalRCdnRmYUkyL3B2VSt0eUw4VHVRVmFIdUIxY2pWU1hVOTRCR0JDR2kw?=
 =?utf-8?B?VkxHMzJSdDhYY3dHYkF1YUxrdGRsRkptNU54dFhkU0NjRkNRazhpbU95VHlz?=
 =?utf-8?B?UzhpdlZiQVptZGZoVzljOG1DTVNVRkZMNWlHcVY3NFBzWXRnNGJnZk1TbHFN?=
 =?utf-8?B?alRYUGRVeE5TczFJTTBWSkd3L004V1A0bGNicUhrWXpCRW9HYmNoRG9ZUVpP?=
 =?utf-8?B?cDhGc2RsWm10YmRVNXJvRWY2b2J5UUJoMWwzS3pWQWJaT3NuUHpRVUlJRzg1?=
 =?utf-8?B?WWFHdDdVNGcxRE1ZV1Q5YkQyZkhlZE0rWG4xU2FlNlZDYWZzRFkrdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d5c9ecf-7220-4186-12ef-08df4ee40e0e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:15:50.6947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e22ZZMUIflCbnSHxH3pcX9QWhBF6p+V+BSVQ8ktJn5BdU7P3hoaq3JGGbYEusO+Sn6S13Dwi4LcRTMz2C1aabQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7819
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 11:48 AM GMT, Miguel Ojeda wrote:
> On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com=
> wrote:
>>
>> While teaching the Rust for Linux course,
>
> Without context, people will not know what course it means. Maybe add
> the company name?
>
>> integer, so it's not clear what values about i32::MAX would mean.
>
> "above"
>
>> This means that there are two ways of returning a
>> negative value to userspace (either Err(err) or Ok(-x)), and that
>> userspace cannot distinguish whether the driver did one or the other.
>
> Yeah, I am not thrilled about having two ways that look different but
> do the same.

Yeah I agree, I think the EB of overflowing return turned to ERANGE is bett=
er
than two ways of returning an errno.

Best,
Gary

