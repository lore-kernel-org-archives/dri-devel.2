Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A365D606A335
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=yHE/pLNj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 120BF11285F;
	Thu,  3 Dec 2026 12:26:36 +0000 (UTC)
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazon11022077.outbound.protection.outlook.com [52.101.101.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFE0310E13A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:26:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUrEftsBMbql31lNXP06/hmYW60QH6/jo2V7hecMOy865wHdPn7PpVjjhR4+S6SsqVlXPZkkoQcStoSgHqbqBYA0d6FZ8UTpdjVQxad1X9tPOxDC9XJX4UMhNhxqA2RyY89zBmLrvFBWFptOSRDTIOqkGKdQZn/wbhYOAzaq4FRsSWEqbhBWWzua8zYsWFPykCK+jHpmpOHxGyeUexAHWGxYkmPKLTAkJuPIoNlXk5j3BKnlwd9zUL5e2/rIpCIBKa7I6vNspTCgr3iQDTkYiXPC7P2ItGyLLKZ5kluFt5E10p6VzdAdO4/5EGHAdEh4X3mLa0hXo/3GGLG190ARxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uvxypSHkz2yCr0yaxZDPOR2L6rUrtro15CFyl9N3HJs=;
 b=O7q9aLuS5uFEALLFtdNOOzKAzlpeBhHUFLoQNdMRwtrAmch+dJhZhLkInFDAtFFcPUOLF233acq3ThVYT+LfvhGH9CskUj2HJu8wg63nVwQQgCtznkYr1TkbOvWAUTUqnZ4ZKojFIsBwi/ZCDQg+LuWZwvzrp8EXpd8ucxKnUOd2KlYo5O3B4So0Imx7LG+Azka3px0oupEsZ0jLfKfkgpXIhZCRIRvjkTETP6YxRsGDpfSAt7hW62rOl+/V3mUaXbiV0QcHqkbZ+SDNd24GN+1Uh4feQg/GmbE3WG7bOFNyUCmPnczWDNbiPtDIRcW1b9fpsQyRqcqnf6i7sDm8FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uvxypSHkz2yCr0yaxZDPOR2L6rUrtro15CFyl9N3HJs=;
 b=yHE/pLNjVutgHO6qCzbvgxM5YmhOD6NZish1yPD0PfjFW5TmnR+L6EhhipjHpk5zSSZP3gPRt382mJ3Knj+kplr9H8rXsl/+MWMp4Y5+8cJeSk232Tg3atqHFL8lh7U365vBEGUAdnRw13FnZu81LqZhvD6KVbuu8kqD/7E6FCY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB666976.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:2a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:26:27 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:26:27 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:26:26 +0000
Message-Id: <DNB3HH9U467L.2K0O1V91CJA1T@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, <aliceryhl@google.com>,
 <daniel.almeida@collabora.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <lossin@kernel.org>, <gary@garyguo.net>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <bjorn3_gh@protonmail.com>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <tamird@kernel.org>, <acourbot@nvidia.com>,
 <work@onurozkan.dev>
Cc: <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 3/3] drm/tyr: use ScopeGuard for firmware loading
 cleanup
X-Mailer: aerc 0.22.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-4-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-4-dakr@kernel.org>
X-ClientProxiedBy: LO4P123CA0156.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:188::17) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB666976:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c9c788f-23b0-409e-487e-08df5138a71e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|10070799003|376014|7416014|921020|261026140227099003|10067099003|261021123027099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|56012099006|261009223027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: D3xtEGb9eBjaIwGnTjklvdQ+PjhNXAXmF5/wzlxuJ+jgnBi5lK3DyGG11Z7e7rGzUIfQsnF7dbe7GI5G8SQAL1p2k02I5CuV6Cb1Je3HGTUhI9AvP4TsMgf9MMxj391vSmMugNCHztjiFcZHlEthGwXs3QcDl+yEYcowPwyjZ5cJz2cx8v1/8u2EcDfrPvLyubkp/IjUUAjttGjK4vGqyFVMxh0liK0ljtdUctYg4Omxp7AKGlUKR//TU0AGkgMyuuQ2ce09csL9ymspuh51gSuhP8zUmUMgKtlD2/7nkqMOzOnqehIWg7p6xN8i39sKEmuaq23dTYCZ4SomzFHHYHFAd99tMixJef9xbOI5sHHZRvdGIRE5ggCYTgqbCOmswHPGP8m+eDsM2Yu93eOMzco5L/aDjDH7wh7VDB2iFsudg3+91wXIuH6bUR1GUsWt1+q+f1PXTUibfx+JhqTz/0F4ZMlYelmYHZlM88SwoKYtQRexJXuptOWztWGAaagJTFcNfXbXm/qZNNijsO9K/Kcz0RdP1Uevkp5S3AZH+WylF7kNMH39GPj1NGprY3a83F9f5J09Z/JpBnXlEGD6PCJtuo/gkJHEcuQ8KCZccZKBq6lcO8kWGIaKKTFzf8GKmY9E5upz8MoRV5gZ5RBlCSZ2RY1Ji1R+I/5Y6qXY1o5mMuxa/qmmfgJyhdGZj187ymJ4lhyLKTwkb40BnwuyWg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(376014)(7416014)(921020)(261026140227099003)(10067099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(56012099006)(261009223027099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlM0MTNBQ0dzK1lqNmFDSGs0eHJ0SmV4c29VV2Rqc3I5OVFEdzgwTW44aGx6?=
 =?utf-8?B?SVRxSm9SZEs2SXdRTnViVEd2eitoVGc4OUtsQlRKeFBCamVzTndiN3d0Tklq?=
 =?utf-8?B?NTJBMWtHNXlKZEtKMktxY01jalpTWmN2NzE2YkhIM29lZ3lYU0JvcGVCYVZ1?=
 =?utf-8?B?K0pERUJuNlVxQlp0b0VvWk1TSWkzT0Z1b0gyZVJxVzlqcDZBZkkwN3BDK2ZX?=
 =?utf-8?B?NEU4ZU05R3ZNYkowaDUxTk5ZTzQ3U3JJazVIVTRMN256d3UxOHVOaXJQTzBt?=
 =?utf-8?B?b2NDck5oc3Vua0lQcTV2YmpGSS85RFk0SVdoRXlCOHc1b0hBM1FnU1lrVVdM?=
 =?utf-8?B?Sy83N2hteGltVk4waGtBMkpMUk9FQkczUm5pWFFrM0pCZFVSUWcyVk1pWnd4?=
 =?utf-8?B?UXdOdzVwbXg1LytHQldxcHRLdWd2WHpCbzRQMW94bjVRc0NNdHJWMjZJUWhm?=
 =?utf-8?B?REljTkFmSjVOd2swK3VTSlVwOFVBTE02VFhuSzI1NGhNODNnSzJaR3NzUzFl?=
 =?utf-8?B?bnRPVmxhL05nOG1MbktrZUwrczY4RVBHeFpKcWdVK1RxSEdMUDhNMEV5d3VT?=
 =?utf-8?B?S3VYWCt4Z3h2cjdKSnBNQThEYXFMMEhHcC9kU3JEdzFLbmMyRDMvcVdHeE5k?=
 =?utf-8?B?OXUvS09wSG9GRkNSWkdNcWJIbTJ2Skk2Z0JJN0RHN05hRXR4REtMbDJFWXNJ?=
 =?utf-8?B?Y1hwenk5SDNJSmp4MkJVaTkwV1J4WWxhNGFaVGthK0ZNNGRYYzZCN2ZmZGU1?=
 =?utf-8?B?bkRJSTRDdFZYRmZmK1VpSGhNaEZUWUtmd0s2RzdFWXRydmZmZ09pWnNKQnQ4?=
 =?utf-8?B?aExRTGxqMTA1Vm93MU41Q2JEeUpnTFREYTYvZzZHL21LWUV6TkM3TUM1S2NM?=
 =?utf-8?B?akV2S3gzaUt4dS9majY0WVN3Q2NYZzZNeDNwM1B3d0ZuMjRpbFN2SHNqN1dt?=
 =?utf-8?B?cFlhcjF0d0FtTjlmVjR5ZktUempxTnFPZVIrQjROMG1hWUV5WE5ibDJmSURV?=
 =?utf-8?B?ZHBSSWt0L1hwdEdhZ2pvUERhYjdZQy9LSys0QTRDT0FRQ1kvemU5bTJmV0M0?=
 =?utf-8?B?bDBnTGxEQldiYWhMaHMxTDJwMEYwMy95RXhyZFhIeHl4TmZlYWU1d3JxSEhL?=
 =?utf-8?B?b1FHU3ZBcmJKQnNjajc0WjFFUVgwYTZmRGs0QVlucld4TWRJQ016cGxnTzNZ?=
 =?utf-8?B?Q2x5d3g3VUQxeU41MDBBSG4yRWphaWMzTVNLZUdPUzdaU0lwUCtnL0tSTjhk?=
 =?utf-8?B?WkhRWjBiNUxKYUpqYWZXSFJnYUk4RTBMS0pqODlHVTJuWjFhSFRKSE5NSTgv?=
 =?utf-8?B?OTBMWUNRb2J0cFhEYzhkZEVrMEdwbTVwUzRNMWdFWVFZREhWVWhwME1iYUpx?=
 =?utf-8?B?NDNRa0xSRXdvbFRzVlA0aVQ2NlczOWFWTGQ0U0oxRHZFaWlCTFJ0dC9GbElR?=
 =?utf-8?B?WTRBVm5OUGpXcWpRTzZ5ZEpUQjdlcW5uaU91ZmlQOEVBZDdOUlQrKy9yeU5K?=
 =?utf-8?B?L3VDU0xqVlRzQ21XbW15VUFHZmQvVHYvVlZPNUZpbUdiU1EyWXdiWDdaRmtM?=
 =?utf-8?B?WXBjWWRZZXVuS2NUOFZQeXh3cGVMenFsMUJSSHl1R2ZBQy9TakowUHF6elQ3?=
 =?utf-8?B?SDZmTG5mNTdIUUY5Q3NiNUhYZzZnYzJZWm11cXZWOTFOWm54SXNJRVJVYU13?=
 =?utf-8?B?MFE1elZLNVdiZkl4U2ZuRDZJbHVMM1dDdDNnSzEvVE1WKzFya1VRYzRMNXNB?=
 =?utf-8?B?QXdWUFdLNjUxQzZEbGlGU01USFk3dGtmTUhOUVh3MGwwWkRmWU1rbzZERVpy?=
 =?utf-8?B?eWJXUGdvMjdubjVQd09EL0NhRFZvN0paaHorMlhxdyt1UXdJNDVkS0Y2L3Uw?=
 =?utf-8?B?S2N2blhKRk5RU1VEOW1NSVJpdi9pa1d2c0lEcFNNck4rRElTOStUWW14dWwy?=
 =?utf-8?B?ZTZ3cDVUajhWbEU1dkFFK0J2WWNvU0EvMEFqTmZtK2dWeFd3ZThRYUxvb3My?=
 =?utf-8?B?Vk41S2VIZHRyN2xLWlltUTJrOWxaMFNPK1ZmVVVGYm9ZcDJyckhWSVU2SHFE?=
 =?utf-8?B?M0luMFBwOU9USTJpaXdOeGFNaDhibVZReklPY2RaampmZ21CS1loUFF0c3N4?=
 =?utf-8?B?ZVp2R1RDZlp2Q3l6dDVub2NHLzlYRDQ0THJBOWRnNVFBTTlaYWZDOWdXOU5j?=
 =?utf-8?B?YzcrcG8wQjBqT3ZjSnR3VitvVmZhYWRaSGFhR0wvYUV3V3F6cVd6TmNNMzl4?=
 =?utf-8?B?UU5CUjRCZkRzMkloU0NVN21kVzZZb2xhem9KOHBlc0F5bWZBd1dsQUFlYTRU?=
 =?utf-8?B?bkRGWGcvNXhtRnVjL2JzQjA5Z3RNcU5kYmdJbDZ4N3hNR1RJc3BBZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c9c788f-23b0-409e-487e-08df5138a71e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:26:27.4801 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mP4/wYWHCKs+SSklrkkCL8bh/BRiWbwbhIfDpjWn1FHA4QLJcrMNSq6UnF6bvTgAtYhwzsGOLEElViGHZ4A3wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB666976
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 11:19 PM GMT, Danilo Krummrich wrote:
> Use ScopeGuard to call vm.kill() when firmware section loading fails.
> Dismiss it on success, replacing the nested closure and explicit error
> check.
>=20
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Looks much cleaner!

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  drivers/gpu/drm/tyr/fw.rs | 59 ++++++++++++++++++---------------------
>  1 file changed, 27 insertions(+), 32 deletions(-)

