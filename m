Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BD9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UfH7EwQz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4602010E6E7;
	Fri,  4 Dec 2026 04:40:59 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013071.outbound.protection.outlook.com
 [40.93.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 547C010E6DF;
 Fri,  4 Dec 2026 04:40:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uELheeqYZ8gPIvdXNivQklJLqN3U9+zQeIl0RZftUfgPmmscBFdZwjt9D20n5Ls2f0Vyp5GatBqW0S2cbngd9Bg9/ApxCIA5vdGRIuYw/tbyuRdjIyjTCKOP+pZCpxXyoFwVdY+ODmzwMHR/LTwjURtA3PYjfWHt57m95I/HUHx1y2I7ZzbZLyFHySluAfHIiozRxvwA5AluKue0PUfxY+gmviiv4ufva3/pI0FQpsmMGFQ/o5eNIXwyDlXhtl11ypb6J20k8UgSwNs2KzLz4D0JSuIXV8GNJntsjmrK/ZCZxE/I7ijNkRjIJLQQmJjD/n/0uw7vWfIG0XQ14bQrQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BYnhhaIt3B1YZJi63CaUnWZQEe+/TrSlvCOxWvfujTY=;
 b=p1jbqqA0zH/70AQtW07ccoALyBYl7eLINDHgqqZJJeQgDWtjbWeW05bbVe1vjzLLFLzdP6IZfWv068FiG+f/QDYg7opPsCiqxr+Vod4J50ogTltYXD8Xwgdqi6wafne3vUM10wnAVkSg6JBizO0ZIbWJMkTMrVtspmCclvHRY1SVDRYO9Fixbt5VTE4jSjeF6e38IUNGOSfbYyP+rL8BPy0MI+VZ1lXCjjxk84Jvz416Zu6FaIcyMzgz0nRW+X/9MDq31MNwZk5EDBvUQAicZp1Mh0jr/z/8MMv+c3uNqsGoRqsE9AK7eTn0zKoUZQe/pBAAEHffvLsyUqukho543g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BYnhhaIt3B1YZJi63CaUnWZQEe+/TrSlvCOxWvfujTY=;
 b=UfH7EwQzy6eNr+Vb0G5qvKUEDnmb7cu2pEymucYMsB9VESWDbeD7LcLaR3DTp5A39k/7yhFc5DMiVWxD6vrlGdBDPaFyYYyCqw79ld/AwyUKqH9An7OL2c5pnV04su8jFz/wIN743jeYuwVAqCJDI1Tb3OcngKSAwpu3AlesDUsVYgb6wyVaw1eDrka8sMXTrxOZt0gUmpB/VZVELpdTryno19QYbOoKMxsD0cHkeRrOuGuzKRWeEhwrxIZ4vAPhRLNTZjyskeu+IOoOb3gZdI7ODz3QMz3KFcth8f//sb0elgnlh9hYqroa2hRdhVtkuoFSfVZa9NKEAPO8/WKbeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CYXPR12MB9279.namprd12.prod.outlook.com (2603:10b6:930:d5::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 04:40:49 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:40:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:40:42 +0900
Message-Id: <DNBO7FID43C9.12XKPH7OHBFI6@nvidia.com>
Subject: Re: [PATCH 04/15] gpu: nova-core: gsp: re-export PowerStateLevel
 from gsp::commands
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
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-4-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-4-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: JK0P305CA0006.IDNP305.PROD.OUTLOOK.COM
 (2603:1096:180:d::29) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CYXPR12MB9279:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b93c89c-807f-4380-eb71-08df51c0c49d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|376014|7416014|366016|22082099003|18002099003|921020|10067099003|56012099006|261026121527099003|261021121427099003|261102130727099003|261102123227099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 1BHf6uwxYHjYgUOncyUByTOwfnMmbWAlrcwWZJihlYK7db443ESsX5p45iVBhnmx4rkTI0tJreLHivBVaiEehJSrh/3v8+rMg7LUCEJbfGWcAO4XWvJbXo0v8PnuzS9chzPHv0O2wzQbj6IkLCoZoCyd/h6wpzotKkgigFlbMWgJSEk40bUEEG5oTeNDa/+c8u9YBKoy3qpFR5lOhGB0DO26L8virDmjnLpGo4U7hqeSJ+MV161NJxbNddB+9iWU6TUo4gCKGLz6kgJYKGn7Op1ifvWOG7d3e1+mXJCn+RKsuYk7j9Ud8MyxMRl/cJy/cpDExWmB5o8Hc2wg9dVIX4LmkAIu9QjUJn2EBfvc+h8kpeXeXnXnPK+6OLEDZPS/+N72en1cV7NpPK7MYR2hdQzGtTUrZbtIXiUZTUpXpHNGg/AzFkV5zBnfwbI/n2iSWLVRAs+l7jbevSoUekCbuQU1E3hgYlycYwtKbXGycwHtUpoFRmO+wlpSNKjtJw6ZapRsSC9HKVYSM+vRA3rqmhI4meYy8RqS5jmdL8HKUbIk1mre1i4N5PKsMLA/DO+hf1abg5804OCsp83/QFEoYXBa4VyoMpUi0JOa0pc4d+kkjVnVu2tZ79O/uh1DvNswDgZOxibp8GiMDVrrfZ49rjGrKob9QUJmGAEKLMp9N6mDZWBKNOdLkiY3HUMkrvVgRp2cIpC9XC3lzmcOY6kXcg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102130727099003)(261102123227099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXZPK244QUxzcHFMdHdKK29FcmtwTHNoS25Ja1JzWURxR2FJTCt2SGZQZjZS?=
 =?utf-8?B?YWUzNWVVYlp0Uy9tTlN5QUVTQUptMDdNM2FVN0hhKzBCMkxNWEMzQWRRUDhR?=
 =?utf-8?B?M1VaRVl2K1Y3VFNlQll6RXhhQTluV21aK3NKV01uZ051NjJVT210WW5DZlFD?=
 =?utf-8?B?TDBkQ2RodklvbjVicmg5czlqalFhUlAxeEZmaTYvTXg4TmxjV0NlaC9ZNXpS?=
 =?utf-8?B?amRMUnJsK0tiK3Bra0Y0MFowZmtUeG91bU1sY0t4SFV4dk1yd2RYMjg0TEtF?=
 =?utf-8?B?NCtkOGJHZ1ZFOXFqK1k5ZVBTazdQcERoa01SRTFqSHRkem5WTzlzZjFGenZw?=
 =?utf-8?B?blZCczVXai9TMlhSd1dCNGxvUEp4M2lwcUx5REVzenhVMlVXYkJNUWJyV0JH?=
 =?utf-8?B?MFpmSWY4bjQwbGpoaGFUcWlJc3M5dzJQeDBiR0crQkR5ZDEySWViWnNlWFgw?=
 =?utf-8?B?YS9zcG4wT0dLb1R1VEFsRmhHK2hCc2JTRkZJUmRuM3ZPRVZiZUNUaU54eitH?=
 =?utf-8?B?azVpR1F2Y09mTWFhcEhIOFJoeEYzS042bXFJMHlxbDFwYlYvSFNsdlhYaURZ?=
 =?utf-8?B?Q3ZhNGlISENLMXdEUWo0S1k4dUhhTFhDcVczUVFHanpyTXl2VUFldFZJSEdZ?=
 =?utf-8?B?NlAwVHlOY3VaVkhzeW9EZ20vVm5pOVJtV01VZ1NRM0tBbmtYKzBya3RiM093?=
 =?utf-8?B?UVJFaGVBY0o1N0I4S0ZaQnhGcnVJd2hJVVh1bncrYnJNOUFPUFN5VGdMTHEv?=
 =?utf-8?B?dW10Ui9kdnJBUnBsNXFjQ3FwWW9xQ2FCZ0JyTjYvQkhJMjZ3TDVrMW5qenBO?=
 =?utf-8?B?Y0s5ZlJKRzYrVGdPYlE0WktwcCtSUzh6OFVhTTVxR2pCS3UwSlZmTkRKb3cw?=
 =?utf-8?B?N0JnL2lLYm1YYkZzdjNIaFhmaWtVeGhmTkFHZ2hLTGNHbTVVQXhIb2d5SnFr?=
 =?utf-8?B?MDBmeUc2c1Q3ZUZYUVlkcnQxMi9scGhnK2VpQ2w1QVRMWWdMK0gvOGtvOVZR?=
 =?utf-8?B?T3V6SjJYU0ZZMFRuclMzQ1l4cTdFZy8zZlViSURnd3dtYk8wdGdjVFBuTXps?=
 =?utf-8?B?ODQzNDJlUEFSSmlET21FeUdqbktCVTNVbnJDWTZucUZYeE5NWjJPVldlYXlo?=
 =?utf-8?B?MVczbUZlQnNIUFNHc1ZPaTMzNU5UaFFheWZvVE5JcGc1RnlsTzBKa1JWUTFQ?=
 =?utf-8?B?RXBoM0ViTi9jM1ZuS2xsWk9GaWpXcXlod3JHTWYwWm9ydGN3cDBJcXBlRGd6?=
 =?utf-8?B?QnN3cE1vRlNOZjdybnN3UkNsNWdhRm5SR3pGTlhMZnVTSGNxSmJ6YjFrUlBF?=
 =?utf-8?B?RG5JTzkyZzhYYS94czFjZW5qVXFJMDR1VHFpOEpFMDhFZmRVUFJwSlhLbVMw?=
 =?utf-8?B?WkZSS0cySVBDTG9oWkJFYy9CWHZxQkNkRnBvaVBVT3hsUm9CNmkvczRNdG9T?=
 =?utf-8?B?MjREazhrWE16ZnJtSFUvQnRabllXVjJrWGp1MXA4WkhBVklsV2JqZUcwOTZU?=
 =?utf-8?B?MURNcGJla0JvSS9JUGRFWXlVWUFhU1RmTkFIY0Y0bXdZb1ltblU4YTJXbzd6?=
 =?utf-8?B?UE5Yb0hGZEJiclFvQUVsWnN1TDRWeXR4eFNWSXRESlQ5MVZBYjJOUjFoa2RE?=
 =?utf-8?B?SEtpQ1A2S3MwWUJhSmVET3NvWEpFVVYzS09pTndJOThxS3BHcitCb05kd1FV?=
 =?utf-8?B?dE9lY1JGWGFOVFNrZHZ1WjNBTXd2NE5mTm9mTmFHQWdOUHgxbnZCV1lTOGZl?=
 =?utf-8?B?RUtqZW9VQjZuRlRkR0s1cjlRa0tST3UzUGkrVk5iZ2I0dTFEKzlxU1VIL1hS?=
 =?utf-8?B?NkpIM3FEQzhRcjBQb2ZWMDhKYTJINDc4SGlINjRhUnVqQTV2UEl6dUppWkk2?=
 =?utf-8?B?aklCaGtCRFUrczVOdXdoRnpwZHpQS2RVYUE1MDhMWWIwOWRZWVJGc29TY1Qy?=
 =?utf-8?B?d0w1Z1ZZWkQrL0dmUG1uNnJXZENndUNXQXJlcnQ0M29SR1M2RW1TeVpjY1lp?=
 =?utf-8?B?WE1rVjlvVm5jMU5XcnhwaTl0ZGlNQ3R0RnBidW43K1dPR2tJZEdoNnN4Z3pF?=
 =?utf-8?B?czRJMWlZOENrT0hPUm9IaURTUXY4VHp4dWhVc05aQjQwWmg2d0FTOUp1RXRH?=
 =?utf-8?B?YjdEZytOTUVqQ3ptOXdhc2JHT3B6bmhIOUsyNGY2YlFFdGZ1c0lSOGVpUk5p?=
 =?utf-8?B?VHFVUEtpSG54bGlRNUtkZHdvdnJCb3Z0cmE0U0dZTkNvTHRiVkVJSlAwcG1G?=
 =?utf-8?B?TzU5MjNjb291aGVNUy91cEY2Z0c3TFJEVjhZREVHTFRqYzFVbnI2b2tQUHZw?=
 =?utf-8?B?L3lsVVY2VmRrTytGZjVPVmFKNSs5K0k5dlMvTlZ3V0xRNE8xR2hITkJRclUy?=
 =?utf-8?Q?RlCUvfQHFU/3LRhcSWbOaPB3tw5ejEEeBZD6ye5AznCma?=
X-MS-Exchange-AntiSpam-MessageData-1: ZhGLs6SxNLiJHA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b93c89c-807f-4380-eb71-08df51c0c49d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:40:48.7676 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hbf4Sp0UXglHjZzqw7RHp2rWPtEvolx+HLHo6eZvI2W5s4Hvd1fVjyICHoeJd0EGfifhrGd8ku4lGRg36Y1Umw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9279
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> PowerStateLevel is currently re-exported from gsp::commands::rpc, while
> the upcoming GSP_SUSPEND GMC command will take it as well.
>
> Re-export PowerStateLevel from gsp::commands alongside GspStaticInfo so
> both command protocols and their callers can share it.
>
> No functional change.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
