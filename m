Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBC4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:57 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2316C10E9F3;
	Mon, 30 Nov 2026 02:31:57 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022121.outbound.protection.outlook.com [52.101.126.121])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A96910E9F3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:31:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DuMCRslnuh+3E3UZDdgViaBC0IRQwPrQPM0PAfdzJLP+CC5xXjciRaN/fxRevLHKC1gAH2tBq+6qwXZxavvT7LqYPoZtHPVyz5sZxwa5fsmGeGLNpmW4F4pQWVbuwQcyL7bT7kB5c93OLG3FILZU99NnYYkxVLQKTbEZKY4WwzZ6ZH6pzj0eQba4o6dZTfuZ6bsGd6gO1RGex1Wn3ZkvCdhU+BsWoC7E1YrcXjIROHnc8Ktf2Er4ACxndML2cceDdkHXAwlPF54JEPispWGL71IRmtcY32NfzY15JcT4FvILz4lk+AfG7nCS7gsRc9BfqfLMKIKesyoQOloBaIdysg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XC7begqGlxLqwGRWcS3EJtdXbivs5tFzbVXzL+YB7z0=;
 b=hmV5id2GO44cNe0bjxv8kAC48DvNImTZf8OiP9cA0CK04pbIsNLuc17PtriuXoWK2i/0w/fJWM//7dEQUj4mED4Mj1q4SIuOp+zwBAZDkdwEBqlf9imBQJiFcUO2/9b5rOoMalXmmgg8iH8iasl+RU8gUr3w80KaLvidEXiuIuaj8k2drwxc+bcw2asbCasXwqA3wxVKQ0GGQHCIxWGFLs3gfhFXmjj6fpVgl53l2LkvjVuAOoPUpg4KGrXavBCbfo6xE6sO5Xs5wTTppUN7rjKiU6B9GUfgssn8TDg4uwPW+Vrfe9/q3zpSI3bRf7sCCIQdZOOow5WU2bMr1n/3AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 SI2PR06MB5290.apcprd06.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 02:31:50 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Mon, 30 Nov 2026
 02:31:50 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
 Russell King <linux@armlinux.org.uk>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
CC: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, Robert
 Foss <rfoss@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
 <kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, cix-kernel-upstream
 <cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
 <wuyi.shen@cixtech.com>
Subject: =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjMgMC80XSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v3 0/4] drm/komeda: Use the bridge connector
Thread-Index: AQHde/f4EKEubNShYU27xrEVLmt/f7dCKw+AgAPBvTA=
Date: Mon, 30 Nov 2026 02:31:50 +0000
Message-ID: <JH0SPRMB0074E30AD276C4A41789DEBBF54E2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261124094119.3220267-1-Luo.Liu@cixtech.com>
 <DN65NU9ZTJQH.1GRA0TZTLGY0I@bootlin.com>
In-Reply-To: <DN65NU9ZTJQH.1GRA0TZTLGY0I@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|SI2PR06MB5290:EE_
x-ms-publictraffictype: Email
client-request-id: ff765cc9-019e-4ca5-b386-6aa8d2ee101b
request-id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
x-ms-office365-filtering-correlation-id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|42112799006|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info: qd7G7Bo3hK7MekW3/eaIMjJF/YegZf4Zo7vTWsnqGpCI8pi/k4rSCKyq7J+excBO8/DP1OFtw9yBn6mUItTg8rQTW431W6zg3aWFVfVvhU2JAUI7SDNWJcgwW8xwJji9JNtn6+9IwS+y63CSBkuih//G8+0CmRo3UPymoIeeXk8X85VdK3quATXUdfIN1jb3Me1+T2RJxq8pes61Kyq88lP+sj1/Ul9CKAUt+9MaptIZKKHZ94f9p1fsOR3MDqjOEyv+o7rBzBF3hk5F7yi+IN2R3XnkGVEWUclNJlLxXZYDeh+Mfuubb+7nChTiheg9xkyPOxJw/d18C9OQffwwgI5h8GO1qWeJnvC45+DBTMIyQwVFBj4k+kyXTgC0TCossuFSZLpLJBr1Z6kYXv2TozBd1AwjSVlYkm3swvWNlRxozGUiFwVfyjmol9hbKH92Uh882KPMuDLQlWJMPmVzXXZ/NhfMb/Akt5q3U/6U6rZZ6p6IePa3dbIxbGVfFHNjKZO2Il/QjlCDSIcBSTJ0/o8eHkPimvObtLkIAoh9aG3acaetfq0/bFW52e2nH76jtJPbLSMlH/2wvmvWjg7LYz7RXvQF9iNDBMFYyrLvxN7ScAcOxj+iaLwA1xSMl7FEqz3MvJngq4IEHeqDppcaFHABGtcRQohWa1MVATxV7cM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(42112799006)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U0d2ZTl5WlJOVXVKSFFONzU2dEhuenF4RjhQL2VYYytmVWpXaCt6cnJXY1M5?=
 =?utf-8?B?V1BwNVdYaFV6ZjE1NzFVRzdzUmRobDRtbVgybnlOTWQ0UFJEQ0lHcGVrd3FQ?=
 =?utf-8?B?WVFhWlo2ODdBSlVKVG9MK0J5U1BpMVp6Z3hXMlpSdnBibWJqQVJXYjF1T3Na?=
 =?utf-8?B?OGs2LzdUbFhZTjZDOHBjWURScWxJSzdGNHA1ZkVoNFRDR1Y5N0hXTWxFWUFZ?=
 =?utf-8?B?Sk5iRzE1S1NOd2RWSzF5M2gwSmdwbXJ2QmwrZEFtMExpemhQRzd0bExiNlpI?=
 =?utf-8?B?R1ZWM0xUVGp0UXYwRURsRGRZc0dkZ1dqUGpwS04remhwa0hXa3RodGxNNndH?=
 =?utf-8?B?eFhTbHFXZnBDTUZCdG5wMkY3VTEwUE9qK0I0eWdXaThoZjBXVlBQUXRzUXY0?=
 =?utf-8?B?Mkp4cE1VelN3WWF1SDZCY2ZrMGFZeTNhZ1FBUTNuK3ZyODVWZjNscEVucU5R?=
 =?utf-8?B?RElZSEcyMnllekNvVXZ4MmdvUTNEMWMzRlRXSHdIWHB6VUNkTmQ2dFhuSjgx?=
 =?utf-8?B?L29sVEIyWEdRL2piL3lQbmxyRUQwSW5QUS90aXBjUDBVQk44d3kzNFhuRnFx?=
 =?utf-8?B?eW8wMVpic0ZEbkRQei9EMmU0a3I5VmpsZmJkS2FEVk1SeEN4eFhlalVBREZj?=
 =?utf-8?B?NXRHL3Rxem1yYkxHTTlUT0lMVFdTcEdEUFh0aXFhOWRHWmRwUHlCNGFhVjQ5?=
 =?utf-8?B?Tlg4bldIQVBROG5ydzBnTGZVRlN0NDdVeUp0ak5UWnF3TEY1YUFEclY2TllW?=
 =?utf-8?B?T0JQMEFBYzVYYnJhUUNIQ1Iwd0VJdlBTUGJhbU9JaEtOSlZMK2ZPeS9NaG1E?=
 =?utf-8?B?SEFHcGlGcnRpby9MKytOYndyR1g4OXFLZUFZbm9ucGI1RFZIYmlHYmxoKzhz?=
 =?utf-8?B?VVp5bmxULzZwb3M1NlNaREhoWVRYUDBxY3ZwU3A0ak9RWk03bDYxQVZOMXVB?=
 =?utf-8?B?WFhIOFpvZlpYUUV6WU9kUFg4OHhrQkxvaklFK2FQeUwrUkJUTm9oWGVuUkdj?=
 =?utf-8?B?czJCd21VTURLWGkrUkZxdjF2VjVTTjdBZGhWNFJKTStsTkZobnNrTWFVSFAv?=
 =?utf-8?B?ZHovVFlWdXNjWUJ2Sm5rV3hLRnAzUjc5RDBETDJiWVdpT0lNWEQ1aGNDZWtm?=
 =?utf-8?B?U0duOGxjeWg4b1BER3AzQUp6NXFQV2ViZlNjMFdoQis1R2x3NVlDckZzbkxs?=
 =?utf-8?B?QkVBOFRDdjhCTFZ6ZlBub1NkbG5pZjFob2EzOFRrbjNOOG1CTks5Rm51Rkly?=
 =?utf-8?B?YlIyU0R3QVNnaGx4K3oybTJlTjFKSjVRVU1ZWlpBWm9zNXRIYy9meGtqd3Ev?=
 =?utf-8?B?aDg3aVdzUlQrcDA3RjB6UDVJLzFTZFRWb2wxU1k1RHR4bUwzUDVZTGlzdlo2?=
 =?utf-8?B?Tkozck9abldGbnRJcXVCd25JNmFhUklWOGhTWFIwTmQvc3pPb1dYUnZ2Ymgx?=
 =?utf-8?B?emU4MnpvekN0enFqTExxL0l2NjJBNEUrQVZTUlcwSEU5Z0pLeDBrcmpxWlAz?=
 =?utf-8?B?OHg2bFFhNjBpY2JHRDkvMEg5NGtSd0cvZU8waU9WQ3J2NVpZRXZ3b1psd0cy?=
 =?utf-8?B?TEZrcDFxcEJDMUcwMlNSaHRsZENKY2xUbDZnSVFRTDk1RTJ3SUZWY1BRbU5I?=
 =?utf-8?B?VGNoZGJRS2VOTFl1Mkp0aDBtYjgrNkI1ZUE1azE1RmY5bTFpS1IxOTVCMkFu?=
 =?utf-8?B?Z01ZYWl3OHpEVDVmbXJBQXB5WEFQd1RncWp0bG1uaUtVaVM1em56cWlBMkJ3?=
 =?utf-8?B?Qm0rYURYN3R4b2VPYzVJOVJQeW15bHJ2TUovd3grOVg4eTdhcWhGN2pRdm82?=
 =?utf-8?B?R05CRjIyOUxKQWdDSWE5NWg0ZTRxdmovRXZZUkUzTkc5QVRyMHRXb2hIQ0hl?=
 =?utf-8?B?SjlBb3R1Qi9tOFhxdllsTWFySytNNXBKZXFkTnBkWjBiMGlrdVFOMzRTMnVX?=
 =?utf-8?B?MkZXOGVHMGJwRVVPOHhKWWVkK3dId0xtNG5xN0hQV3JqNHJxcSs5alNWVVlo?=
 =?utf-8?B?VmJEY00rWDZmTllYcVhCbVlndDVWU0pOTGJCang2ZUx4eXpRbUZpejlFR29h?=
 =?utf-8?B?TThXOUdDVnd5YytzNGh3WGg0QnVkQi9XQXkwT2VGQmVsa2UyU0tJWWt5V1lP?=
 =?utf-8?B?dEp0MVJsdHVEblViUFlaVHk3OThTUHBZaFU3MHVIdlU5U1c4MWN1VldjLzE1?=
 =?utf-8?B?R2E2WFhBQmU4dllwZkZiN0FVSW5rWnI0RU00ZXB0NG9ONFNheTlad2Y3MEZH?=
 =?utf-8?B?aGRoZ0diVzNQazcrRU80RXh5MlFXZlZiam5PbGlMbXkxMHNIVDJhNGxKeTEw?=
 =?utf-8?Q?zSQFHp1UVt7BygXQn2?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 02:31:50.3722 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vjCeJs9bSK2q/CgtkoqZblDx8htC2N5g9oRA/V8u4Nuxgv2CBx9p27zqtlL3yU7Wyt2EB1ttRPuJ/SY4vqb8AQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR06MB5290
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gTHVjYSwNCg0KICAgICAgICBUaGFuayB5b3UgdmVyeSBtdWNoIGZvciB5b3VyIHJldmll
dyBhbmQgc3VnZ2VzdGlvbnMuDQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bk
uro6IEx1Y2EgQ2VyZXNvbGkgPGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+DQo+IOWPkemAgeaX
tumXtDogMjAyNuW5tDEx5pyIMjjml6UgMTowNQ0KPiDmlLbku7bkuro6IEx1byBMaXUgPEx1by5M
aXVAY2l4dGVjaC5jb20+OyBNYWFydGVuIExhbmtob3JzdA0KPiA8bWFhcnRlbi5sYW5raG9yc3RA
bGludXguaW50ZWwuY29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsNCj4g
VGhvbWFzIFppbW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBMaXZpdSBEdWRhdQ0KPiA8
bGl2aXUuZHVkYXVAYXJtLmNvbT47IFJ1c3NlbGwgS2luZyA8bGludXhAYXJtbGludXgub3JnLnVr
PjsNCj4gZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiDmioTpgIE6IEF5YW4gSGFs
ZGVyIDxBeWFuLkhhbGRlckBhcm0uY29tPjsgQW5kcnplaiBIYWpkYQ0KPiA8YW5kcnplai5oYWpk
YUBpbnRlbC5jb20+OyBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZz47
DQo+IFJvYmVydCBGb3NzIDxyZm9zc0BrZXJuZWwub3JnPjsgTGF1cmVudCBQaW5jaGFydA0KPiA8
bGF1cmVudC5waW5jaGFydEBpZGVhc29uYm9hcmQuY29tPjsgSm9uYXMgS2FybG1hbiA8am9uYXNA
a3dpYm9vLnNlPjsNCj4gSmVybmVqIFNrcmFiZWMgPGplcm5lai5za3JhYmVjQGdtYWlsLmNvbT47
IEtvcnkgTWFpbmNlbnQNCj4gPGtvcnkubWFpbmNlbnRAYm9vdGxpbi5jb20+OyBMdWNhIENlcmVz
b2xpIDxsdWNhLmNlcmVzb2xpQGJvb3RsaW4uY29tPjsNCj4gRGF2aWQgQWlybGllIDxhaXJsaWVk
QGdtYWlsLmNvbT47IFNpbW9uYSBWZXR0ZXIgPHNpbW9uYUBmZndsbC5jaD47DQo+IGxpbnV4LWtl
cm5lbEB2Z2VyLmtlcm5lbC5vcmc7IGNpeC1rZXJuZWwtdXBzdHJlYW0NCj4gPGNpeC1rZXJuZWwt
dXBzdHJlYW1AY2l4dGVjaC5jb20+OyBXdXlpIFNoZW4gKOayiOatpuS5iSkNCj4gPFd1eWkuU2hl
bkBjaXh0ZWNoLmNvbT4NCj4g5Li76aKYOiBSZTogW1BBVENIIHYzIDAvNF0gZHJtL2tvbWVkYTog
VXNlIHRoZSBicmlkZ2UgY29ubmVjdG9yDQo+DQo+IEVYVEVSTkFMIEVNQUlMDQo+DQo+IEhlbGxv
IEx1bywNCj4NCj4gT24gVHVlIE5vdiAyNCwgMjAyNiBhdCAxMDo0MSBBTSBDRVQsIEx1byBMaXUg
d3JvdGU6DQo+ID4gVGhlIGZpcnN0IHBhdGNoIGNvbnZlcnRzIGtvbWVkYSB0byB0aGUgbmV3IERS
TSBicmlkZ2UgbW9kZWwuIEJyaWRnZXMNCj4gPiBmb2xsb3dpbmcgdGhhdCBtb2RlbCBubyBsb25n
ZXIgY3JlYXRlIGEgY29ubmVjdG9yIHRoZW1zZWx2ZXMsIHNvIHRoZQ0KPiA+IGRpc3BsYXkgZHJp
dmVyIGF0dGFjaGVzIHRoZW0gd2l0aCBEUk1fQlJJREdFX0FUVEFDSF9OT19DT05ORUNUT1INCj4g
YW5kDQo+ID4gY3JlYXRlcyBvbmUgY29ubmVjdG9yIGZvciB0aGUgd2hvbGUgY2hhaW4gd2l0aA0K
PiA+IGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoKS4NCj4gPg0KPiA+IFRoZSBzZWNvbmQgcGF0
Y2ggZml4ZXMgdGhlIHRlYXJkb3duIHBhdGggdGhhdCB0aGUgY29udmVyc2lvbiBleHBvc2VzLg0K
PiA+IGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoKSBjcmVhdGVzIHRoZSBjb25uZWN0b3Igd2l0
aA0KPiA+IGRybW1fY29ubmVjdG9yX2luaXQoKSwgd2hpY2ggcHJvdmlkZXMgbm8gLT5kZXN0cm95
IGhvb2sgYW5kIGxlYXZlcyB0aGUNCj4gPiBjbGVhbnVwIHRvIGEgbWFuYWdlZCBhY3Rpb24uIFRo
ZSBkcm1fbW9kZV9jb25maWdfY2xlYW51cCgpIGNhbGwgaW4NCj4gPiBrb21lZGFfa21zX2RldGFj
aCgpLCBhbmQgaW4gdGhlIGtvbWVkYV9rbXNfYXR0YWNoKCkgZXJyb3IgcGF0aHMsIGRyb3BzDQo+
ID4gdGhlIGNvbm5lY3RvciByZWZlcmVuY2VzIGRpcmVjdGx5LCBzbyBkcm1fY29ubmVjdG9yX2Zy
ZWUoKSBlbmRzIHVwDQo+ID4gY2FsbGluZyB0aGUgTlVMTCAtPmRlc3Ryb3kgcG9pbnRlci4NCj4g
Pg0KPiA+IFN3aXRjaGluZyB0byBkcm1tX21vZGVfY29uZmlnX2luaXQoKSBsZXRzIHRoZSBjb3Jl
IHJlbGVhc2UgdGhlIG1vZGUNCj4gPiBjb25maWd1cmF0aW9uIGFmdGVyIHRoZSBjb25uZWN0b3Ig
Y2xlYW51cCBhY3Rpb25zIGhhdmUgcnVuLiBUaGUga29tZWRhDQo+ID4gcHJpdmF0ZSBvYmplY3Rz
IGFyZSB0aGVuIGZpbmFsaXplZCBieSB3YWxraW5nIHRoZSBwaXBlbGluZXMgaW5zdGVhZCBvZg0K
PiA+IG1vZGVfY29uZmlnLnByaXZvYmpfbGlzdCwgd2hpY2ggYWxzbyBob2xkcyB0aGUgYnJpZGdl
cyB0aGF0IHRoZQ0KPiA+IGVuY29kZXIgY2xlYW51cCByZWxlYXNlcy4NCj4gPg0KPiA+IFRoZSB0
aGlyZCBwYXRjaCBmaXhlcyBhIGxhdGVudCBpbnRlcnJ1cHQgcmFjZSBmb3VuZCBpbiByZXZpZXcu
IFRoZSBJUlENCj4gPiBpcyBzdGlsbCByZWdpc3RlcmVkIGFmdGVyIGtvbWVkYV9rbXNfZGV0YWNo
KCksIGFuZCB0aGUNCj4gPiBrb21lZGFfa21zX2F0dGFjaCgpIGVycm9yIHBhdGgsIGNsZWFyIGRy
bS0+ZGV2X3ByaXZhdGUsIHNvIGEgc2hhcmVkDQo+ID4gaW50ZXJydXB0IGNhbiByZWFjaCBrb21l
ZGFfa21zX2lycV9oYW5kbGVyKCkgYW5kIGRlcmVmZXJlbmNlIGEgTlVMTA0KPiA+IG1kZXYuIEl0
IGlzIGluZGVwZW5kZW50IG9mIHRoZSBjb252ZXJzaW9uLg0KPiA+DQo+ID4gVGhlIGZvdXJ0aCBw
YXRjaCBmaXhlcyB0aGUgdGRhOTk4eCBicmlkZ2UsIHdoaWNoIGFjY2VwdHMgdGhlDQo+ID4gY29u
bmVjdG9yLWxlc3MgYXR0YWNoIGZsYWcgYnV0IGtlZXBzIHVzaW5nIGl0cyBvd24gY29ubmVjdG9y
LiBJbiB0aGF0DQo+ID4gbW9kZSB0aGUgY29ubmVjdG9yIGlzIG5ldmVyIGluaXRpYWxpc2VkLCBz
byB0aGUgYnJpZGdlIHJlYWRzIGFuIGVtcHR5DQo+ID4gZGlzcGxheV9pbmZvIGFuZCBFTEQgYW5k
IHN0YXlzIGluIERWSSBtb2RlIHdpdGhvdXQgc2VuZGluZyBob3RwbHVnDQo+ID4gZXZlbnRzLiBV
c2UgdGhlIGNvbm5lY3RvciBwcm92aWRlZCB0byB0aGUgZGV0ZWN0IGFuZCBFRElEIHJlYWQNCj4g
PiBvcGVyYXRpb25zLCByZXBvcnQgaG90cGx1ZyB0aHJvdWdoIGRybV9icmlkZ2VfaHBkX25vdGlm
eSgpIGFuZA0KPiA+IGFkdmVydGlzZSBpbnRlcmxhY2VkIG1vZGUgc3VwcG9ydCB0aHJvdWdoIHRo
ZSBicmlkZ2UuDQo+ID4NCj4gPiBDaGFuZ2VzIGluIHYzOg0KPiA+IC0gQWRkIGEgZml4IGZvciB0
aGUgdGRhOTk4eCBicmlkZ2UsIHdoaWNoIGFjY2VwdHMNCj4gPiAgIERSTV9CUklER0VfQVRUQUNI
X05PX0NPTk5FQ1RPUiBidXQga2VlcHMgdXNpbmcgaXRzIG93bg0KPiBjb25uZWN0b3IuDQo+DQo+
IFRoZXJlIGFyZSB0d28gdjMgc2VyaWVzIHlvdSd2ZSBzZW50IHRoZSBzYW1lIGRheS4gV2hpY2gg
aXMgdGhlIHJpZ2h0IG9uZSB0bw0KPiByZXZpZXc/DQo+DQo+IFBsZWFzZSByZXBseSB0byBvbmUg
b2YgdGhlbSBzYXlpbmcgImlnbm9yZSB0aGlzIHNlcmllcywgaXQgd2FzIHNlbnQgYnkgbWlzdGFr
ZSIgb3INCj4gc2ltaWxhci4NCg0KDQpTb3JyeSBmb3IgdGhlIGR1cGxpY2F0ZSBwb3N0aW5nLCB0
aGF0IG9uZSB3YXMgc2VudCBieSBtaXN0YWtlIGFuZCBjYW4gYmUNCmlnbm9yZWQg4oCUIGFwb2xv
Z2llcyBpZiB5b3UgYWxyZWFkeSBzcGVudCB0aW1lIG9uIHRoZSBlYXJsaWVyIHZlcnNpb24uDQoN
ClNhc2hpa28gcmVwb3J0ZWQgYW5vdGhlciBoaWdoLXNldmVyaXR5IGlzc3VlLCB3aGljaCBJIGhh
dmUgZml4ZWQgaW4gdjQ7DQp0aGUgZGV0YWlscyBhcmUgaW4gdGhlIHY0IGNoYW5nZWxvZy4gUGxl
YXNlIHJldmlldyB2NCBvbmx5LCB0aGUgZWFybGllcg0KdmVyc2lvbnMgY2FuIGJlIGRyb3BwZWQu
IFRoYW5rcyENCg0KQmVzdCByZWdhcmRzLA0KTHVvDQoNCj4NCj4gTHVjYQ0KPg0KPiAtLQ0KPiBM
dWNhIENlcmVzb2xpLCBCb290bGluDQo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5l
ZXJpbmcNCj4gaHR0cHM6Ly9ib290bGluLmNvbQ0KDQoNCuacrOmCruS7tuWPiuWFtumZhOS7tuWM
heWQq0NJWOWFrOWPuOeahOS/neWvhuS/oeaBr++8jOWPl+azleW+i+S/neaKpO+8jOS7heS+m+ac
rOmCruS7tuaMh+WumueahOaUtuS7tuS6uuafpemYheOAguS4peemgeS7u+S9leacque7j+aOiOad
g+eahOS9v+eUqOOAgeS8oOaSreOAgeWIhuWPkeaIluWkjeWItuacrOmCruS7tuWPiuWFtuS7u+S9
leWGheWuueOAguatpOmZkOWItumAgueUqOS6juaMh+WumuaUtuS7tuS6uuS7peWklueahOaJgOac
ieS6uuWRmO+8jOWMheaLrOacque7j+aYjuehruaOiOadg+WkhOeQhuatpOexu+S/oeaBr+eahENJ
WOWFrOWPuOWRmOW3peaIluS7o+eQhuS6uuOAguiLpeaCqOivr+aUtuacrOmCruS7tu+8jOivt+er
i+WNs+mAmuefpeWPkeS7tuS6uu+8jOW5tuawuOS5heWIoOmZpOmCruS7tuWPiuaJgOaciemZhOS7
tuOAguS6kuiBlOe9keS8oOi+k+aXoOazleS/neivgeWPiuaXtuaAp+OAgeWuieWFqOaAp+OAgeWu
jOaVtOaAp+WSjOaXoOeXheavkuaAp++8jENJWOWFrOWPuOWvueS7u+S9leS8oOi+k+mUmeivr+aI
lumBl+a8j+amguS4jeaJv+aLhei0o+S7u+OAgg0K
