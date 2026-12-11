Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A4E606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cyNqAazJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 083C0113273;
	Fri, 11 Dec 2026 09:29:55 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012070.outbound.protection.outlook.com [52.101.53.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59926113282
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:29:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IN7JUKlRL4l2FEuLEf0hHrJdrTkB/md/7DAnSfH9e5uLQJxWA4BD/BV6Mpy9Wt4eq1CqFpnHChVwsnXYktouELRW+hYvcdEUa6jZsEMMEao2fwuUWBoUbDJfN+Eg7WoT4dVBb1s+YX1cdSmz5dkPzvud/huPIM+5lR03jPhUKl/ZpWR8Io7m3lZwK9P3+fDkSLTk4Unig/r8Yvk5UQmQhC5HWhP38sUdUd/YPp1dDpaU6ur18QolY2zmdi6zQFHPsrHH0M+QVnrWF00fqasjDGarI1Ec9rpNjmkikuWlylxjRSUqzOn6BoNQmC3KdZbffH/XzZFBtNH3nt9eWvMdTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8iVNGg5zlb0A0ykJdODzE1HFc84lnoEuwILccL4gYEo=;
 b=kQuLHPfmSd9PPjQSDNaUNVY+5kHKLmHATCROBm3xm4jBN0hOW8+aoXsCt884zUCJpvCihHHBqwhqIXYzPDU2peEB1VBdGuhjVZ2y9Kc0CqzsKi3bxDcnyVcp8C+5o2BUVbqwzNB4vef40GkunHhvuB9HQRKvG/A0c0CXypVUAcdfuRvW9jezrRZd+XzsoT2O3cTLLYN8eSU6BiiX4LPG/wWwP8CF97G0UTXyeiV/hJWrwKSuGPjNAX33whheaVlt3V3oZoy/06DdLF2khz2eef8+SQ+m5KR4KuyevJyCsWBgWvqjCj44OTRiKqnE+eM1uJCXii4PkyxNxaxa5GRZvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8iVNGg5zlb0A0ykJdODzE1HFc84lnoEuwILccL4gYEo=;
 b=cyNqAazJYC9YmeysQs1TXz6EII/jiAXHasNV6njUqLwjwxm4f9mUBQwfmN82p3HSywfYDqnXfK8hsbrFAkAxhk7GFqGtYEkNGYNlDmC7XNGY1Uy0UNblwhBCirlJQJBlH3zikEfi2htK5ZFe3/NeWqj0kbKzbKOa1kb7PW1tU6MvohxZAENjONGsQs5hawX70EHgE8cHSZB7KBc/D62nhyHW+QT5VELfN3Cy0DbnaUVJhnIkkOL3R1RRI8mmPb00JEYrDPBUM2aStvjKsyubJjVLXueOFwRWkY3tyLzJqBQ3VS/SKZjp8PDBcbl6c56bGLxozc0ECK9lVohIA8Ny8A==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by IA0PPF7646FEBB5.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd3) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 09:29:45 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:29:45 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Yishai Hadas <yishaih@nvidia.com>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, Alex Williamson
 <alex@shazbot.org>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: RE: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Thread-Topic: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Thread-Index: AQHdhX7UvJnhDLzxAkaVHqsv04W23bdSzZ0AgATCKDA=
Date: Fri, 11 Dec 2026 09:29:44 +0000
Message-ID: <IA1PR12MB903019BEEC46B90397CDBB16BD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-2-mhonap@nvidia.com>
 <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
In-Reply-To: <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|IA0PPF7646FEBB5:EE_
x-ms-office365-filtering-correlation-id: 071a8712-52c9-4f1c-b655-08df57694ae4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|38070700021|261021121427099003|261026121527099003|261022075727099003|10067099003|261026140227099003|56012099006|261102123227099003|261021123027099003|261009223027099003|261028144727099003|261022105027099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info: QtCe2hZGtDWNjBfwYy39VYaZuWnXhstyB2XbymwRHhkkxg4jvBslJ8ubw0bCczkp+6Nki92r/GCWuZfgkaRwKn9lpw9ciwn9UnvF8NValRKcrftJWpCxrQlhizMz/m1ANOUHVP0JeogN/JMseMXc0aWQae0b29W8zFlVvJrFlPKzXAfQrdXVJfSwgR0v51/FpHztOB07Rq1VcpYLMqiqcBDzLjORu+vDl8ANuSIEUVnJMOsZtjBl3BTAV3TGtwgROUtHOIV/R8wDVWG3uHZ/xPG3MPbVilzL+D8sKSbYwEmSvUyvPc1mZpkRHxuA6S49khUcdeNRWd74V5vUH0y62lLZf8n6KhjUC3h1Fs0Kkwwi22LHcygcLvyrdsL6eQkXrfysraxgJ8TzAPWzBZzPCWSbj+VutfjSdfOQEQf3aiRwrESg7qRQNGU5oFeVRP9cPdd2QifQVjlffDHE2YnCffK4jcFp6za9G3a6cdH95kkPnZEctX96hwD24Nry/hQalg6ZLEGziUM9xDsPGRJiVmf3DsSGMOpbIDOIL/OTaosXCdG+it6F0Ul/YjFa1h6dCbX2MqfvvTEXBkeA9JHimOKhdrUv8HEzqHmCYYOUlDEeQD+/7TCtegKrOaiknK+YXuzmxLRqZJHo9gKDyRp4w0G+K0op2nGqENRVP/lfrndfDbhGSMlv8IuTKbk4o4Dmuva8z1CvOaR5JvkRh57UJbHpNPQgrIyMV2lUl5QcODc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(38070700021)(261021121427099003)(261026121527099003)(261022075727099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WkprWTU4UE1tQU9GbEdlS2FELzgxUGJQbWJteEpXd3pHaFNYQU9kSmNFK0Rt?=
 =?utf-8?B?alYxbjN5akFWZzZMMk8wWk5oVERDYkpDUXA4WXRjRitha0xkalI0VXdHTWhq?=
 =?utf-8?B?N0t5WGlxOGZhM1NqVjg2MzlIcHhIVWV1UEllTit2OFpnV3ZJSFhPK2VSV0Nt?=
 =?utf-8?B?dWZxNU9GeVpac1h4cVhna3ZENjNQeUZlQmkyWHJVbVJUNmk1d2dtRlp0alZ1?=
 =?utf-8?B?UVRuMDFYZDRoYkhxdEhHZ1lYSzhMR1FVT2ltQmJTUGZzQzBaemwwdEhyVEo0?=
 =?utf-8?B?dERKbUNrNHk5VXcyUEpOM08wN3NhMzhyV1hNaUs5dE1xZm1HbVRWQkhNWEFW?=
 =?utf-8?B?akt1UFovSUViNWdpaWRuYTd3dnNIQk5ZNkxYeS9oUkVEYnVTdEhFNzFSMG12?=
 =?utf-8?B?QjlER1U2OEVpWmhwUlB6eE0vS1ppVDZwMmVrVnFlZEUxVVY1Wkh5TVhXd05I?=
 =?utf-8?B?Y0lHeDdoanRTV3ZEaUJlK3JuUk94eHY5cER1dlUwTkxYTzJPdVpQNHU4bGJu?=
 =?utf-8?B?bnBSWjMydlQya3RiNE5ucFpIQVhnRlJzL2VoMktBRUVkdmI3c0tpc09tbmZl?=
 =?utf-8?B?S0hBWDMwRXVnejdETXpudFRzNmV3RzNSdHJ1VUJpT1NyTWFUK0RzS20zckFv?=
 =?utf-8?B?TjFranJFRVRtb2lLanNIR2RqVFJUWVRlMjBpNlc5bXdMR2VmOURFcFM2WWFE?=
 =?utf-8?B?TEdic2FRN01UeFBpRU5TQitoQzNLNEN4MzJsamF4Y0lIMUZKRzFLNWdQU2Z0?=
 =?utf-8?B?Qzlja1liRjJFUTJQZW1nKzdUK3VIQzFzd01LUk1vQ3p6K3JMcm5iTnNXRTR1?=
 =?utf-8?B?QVVINitWcW5xeXRvV1p2dE9DZDhiR2s2ZmtBUkVuNERHWTBBaDYzZjlsR0Ns?=
 =?utf-8?B?UG1mYVlOWFpkckVBQ0wwSmJsWEZmT3dzci9CdFM5ZURYTFBldWdGRHpkWWp1?=
 =?utf-8?B?RTFoaTd1eHd3ODZaM2I1TGxYaTRHVGJnMkl4Zlo3T1N6aFpUM1M4WnBXUUwv?=
 =?utf-8?B?dXR2WU1WOHkwKzNrUENjZy9YOGQ5emMxVEdBVm5vUkdtRVB5SGc5dHRwQ0pJ?=
 =?utf-8?B?bmtRZTBCNkVrc2U5SlVkR3U3OEtmeEZwS2ZnY1FzSENOZ05WeWZObkgzR1Na?=
 =?utf-8?B?MFFGUFdwV3RSbnJWMzZmZGVzeVo4c3Jsek4rVnFESTQ5L2VSYTRlZjE0cjhZ?=
 =?utf-8?B?OFBSN212bVBvTm1wQmRkT0JqYklIL0dOWFBGdzN6V0Vza0xIMkYwTFJJcSsz?=
 =?utf-8?B?cWt5VW8xOEJFd2wvYWVsbEh6dXhFUWQvaEl0OGFRL1lHRlZiTnI5SHZDcEkz?=
 =?utf-8?B?QmtZckYrSFhCMkN0ODVZejlobDRrcmV5bkV3L3F4L3RRczhQNXJLdUVPTldU?=
 =?utf-8?B?ZDNOQnNKY1VZKzFLbDVXcEVXQ3NOeGprU1R4akVYNTRObTlqU3QxRFZncTJ0?=
 =?utf-8?B?N0Vlc3M5ZUJMV0NTRlpWT1hJSFBTWlFJWG0yWUIzc3IrN2RmSGtWMFAyakFs?=
 =?utf-8?B?V2RQZ0Fpd3k1eURiSFc4bXZTZERQN0VqbEZKbUliSmlMOFhodTFodU0rd2Zr?=
 =?utf-8?B?djBQS0VudVNxMXVmVzhTSEJYY1pEN2ZaZVFKQnhMZ2dYYkVyOENSa2plNy95?=
 =?utf-8?B?a2xMTE50cmF5YmV4QnVtYUhrVVAzSTArUmlac3RlcGJqTWJDS1pKcFIzb1NX?=
 =?utf-8?B?cUE3QmRGL0taR1pvckpicHhLV1FRTzl4M2FrUzdCMzk2U0Frd25ESEFVK1l0?=
 =?utf-8?B?N3hmOTZpOTY1SG5QR0JMUmFCS0pWOUhpQzN4SGlDSFhWQ3Vaa1VIaU05NW5Y?=
 =?utf-8?B?R0ZDRlFab0dFNW92ejFPbldPVWhDd2NHa3pSMDZBTE9DZ0NweWRmYklkVWFj?=
 =?utf-8?B?RXFVRnMxbG9xdDF4VHQwUUlmdEZWVFh0QVgwNkcyZ3ArNUptSEFtdEpXdnRS?=
 =?utf-8?B?QnFNSGhheHhqQVQ3eFZPMmgvT3d6N1JoNFVYSDRwc3NyUFRoellkUmRWUUFt?=
 =?utf-8?B?ellQNTJJaW95bXg5Ylp0ZitHT1RZWnUvTk1tOTBTTEs5Qm1XSll5aktpYTZj?=
 =?utf-8?B?empObzZJVm4zOXBBS0s2dU5XMythRG4ybUQ3eVN0cVh2c3ArejQ0RGx5RTRq?=
 =?utf-8?B?S1RScEpCVDdHR0dWOHErajVBSnZQSzlmdXRBczJvQ0NBVmQ5eTY0cm9pVExB?=
 =?utf-8?B?Ynp1STN3ajJHaDRsQWRNVjFlNDdiMTB1cVpVN0FwNmF2c3prbXZDY21PWGlr?=
 =?utf-8?B?dmxNN1ZCakZVK2N6UHlZU05sTTZuUWkyWVAvZXJnRTZNejRRNmtqNjhhSU92?=
 =?utf-8?Q?aar90HDosWts1VxQhl?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 071a8712-52c9-4f1c-b655-08df57694ae4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:29:44.9111 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CkM2DEy8K1/JRRZTs3HTnYqPIAsqQDQr8H32PKiDvZlcfkTHK/2qzkycZYyq0cSiuN8AJf43ikb5LwsXij1ctQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF7646FEBB5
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogWWlzaGFpIEhhZGFzIDx5
aXNoYWloQG52aWRpYS5jb20+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgMTo0
NiBQTQ0KPiBUbzogTWFuaXNoIEhvbmFwIDxtaG9uYXBAbnZpZGlhLmNvbT47IGpnZ0B6aWVwZS5j
YTsNCj4gc3VtaXQuc2Vtd2FsQGxpbmFyby5vcmc7IEFsZXggV2lsbGlhbXNvbiA8YWxleEBzaGF6
Ym90Lm9yZz4NCj4gQ2M6IGt2bUB2Z2VyLmtlcm5lbC5vcmc7IHZpcnR1YWxpemF0aW9uQGxpc3Rz
LmxpbnV4LmRldjsgbGludXgtDQo+IG1lZGlhQHZnZXIua2VybmVsLm9yZzsgZHJpLWRldmVsQGxp
c3RzLmZyZWVkZXNrdG9wLm9yZzsgbGluYXJvLW1tLQ0KPiBzaWdAbGlzdHMubGluYXJvLm9yZzsg
bGludXgtY3hsQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYyIDEvOV0g
dmZpby92aXJ0aW86IFJlbGVhc2UgdmZpby1wY2ktY29yZSBzdGF0ZSB3aGVuIGxlZ2FjeQ0KPiBJ
L08gc2V0dXAgZmFpbHMNCj4gDQo+IE9uIDA2LzEyLzIwMjYgMTQ6MzgsIG1ob25hcEBudmlkaWEu
Y29tIHdyb3RlOg0KPiA+IEZyb206IE1hbmlzaCBIb25hcCA8bWhvbmFwQG52aWRpYS5jb20+DQo+
ID4NCj4gPiB2aXJ0aW92Zl9wY2lfaW5pdF9kZXZpY2UoKSByZXR1cm5zIHRoZSBlcnJvciBvZg0K
PiA+IHZpcnRpb3ZmX2luaXRfbGVnYWN5X2lvKCkgd2l0aG91dCB1bmRvaW5nIHZmaW9fcGNpX2Nv
cmVfaW5pdF9kZXYoKSwNCj4gPiBhbmQNCj4gPiB2ZmlvX2luaXRfZGV2aWNlKCkgZG9lcyBub3Qg
Y2FsbCAucmVsZWFzZSB3aGVuIC5pbml0IGZhaWxzLCBzbyB0aGUNCj4gPiBtdXRleGVzIHZmaW9f
cGNpX2NvcmVfaW5pdF9kZXYoKSBpbml0aWFsaXplZCBhcmUgbmV2ZXIgZGVzdHJveWVkLg0KPiA+
DQo+IA0KPiBTa2lwcGluZyBtdXRleF9kZXN0cm95KCkgaGVyZSBoYXMgbm8gcmVhbCBlZmZlY3Qs
IGFzIHRoZSBkZXZpY2UgaXMgZnJlZWQgcmlnaHQNCj4gYWZ0ZXIgLmluaXQgZmFpbHMuIHZmaW9f
cGNpX2NvcmVfaW5pdF9kZXYoKSBpdHNlbGYgZG9lc24ndCBkZXN0cm95IGl0cyBtdXRleGVzIG9u
DQo+IGVycm9yIGVpdGhlci4gU28gdGhpcyBpcyBtb3JlIG9mIGEgY2xlYW51cCwgYW5kIHdlIGNh
biBjb25zaWRlciBkcm9wcGluZyB0aGUNCj4gRml4ZXMgdGFnLg0KDQpPa2F5LCBJIHdpbGwgZHJv
cCB0aGUgdGFnLg0KDQpUaGFua3MsDQpNYW5pc2gNCg0KPiANCj4gUmV2aWV3ZWQtYnk6IFlpc2hh
aSBIYWRhcyA8eWlzaGFpaEBudmlkaWEuY29tPg0KPiANCj4gPiBDYWxsIHZmaW9fcGNpX2NvcmVf
cmVsZWFzZV9kZXYoKSBvbiB0aGF0IGVycm9yLg0KPiA+DQo+ID4gRml4ZXM6IGViNjFlY2EwZThj
MyAoInZmaW8vdmlydGlvOiBJbnRyb2R1Y2UgYSB2ZmlvIGRyaXZlciBvdmVyIHZpcnRpbw0KPiA+
IGRldmljZXMiKQ0KPiA+IFNpZ25lZC1vZmYtYnk6IE1hbmlzaCBIb25hcCA8bWhvbmFwQG52aWRp
YS5jb20+DQo+ID4gLS0tDQo+ID4gICBkcml2ZXJzL3ZmaW8vcGNpL3ZpcnRpby9tYWluLmMgfCA1
ICsrKystDQo+ID4gICAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy92ZmlvL3BjaS92aXJ0aW8vbWFpbi5j
DQo+ID4gYi9kcml2ZXJzL3ZmaW8vcGNpL3ZpcnRpby9tYWluLmMgaW5kZXggMTIzZmY1MTkzODEy
Li5mMWNhNzc0ODg5ZjgNCj4gPiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3ZmaW8vcGNpL3Zp
cnRpby9tYWluLmMNCj4gPiArKysgYi9kcml2ZXJzL3ZmaW8vcGNpL3ZpcnRpby9tYWluLmMNCj4g
PiBAQCAtNjksNyArNjksMTAgQEAgc3RhdGljIGludCB2aXJ0aW92Zl9wY2lfaW5pdF9kZXZpY2Uo
c3RydWN0IHZmaW9fZGV2aWNlDQo+ICpjb3JlX3ZkZXYpDQo+ID4gICAJICogVGhlIHZmaW9fZGV2
aWNlX29wcy5pbml0KCkgY2FsbGJhY2sgaXMgc2V0IHRvIHZpcnRpb3ZmX3BjaV9pbml0X2Rldmlj
ZSgpDQo+ID4gICAJICogb25seSB3aGVuIGxlZ2FjeSBJL08gaXMgc3VwcG9ydGVkLiBOb3csIGxl
dCdzIGluaXRpYWxpemUgaXQuDQo+ID4gICAJICovDQo+ID4gLQlyZXR1cm4gdmlydGlvdmZfaW5p
dF9sZWdhY3lfaW8odmlydHZkZXYpOw0KPiA+ICsJcmV0ID0gdmlydGlvdmZfaW5pdF9sZWdhY3lf
aW8odmlydHZkZXYpOw0KPiA+ICsJaWYgKHJldCkNCj4gPiArCQl2ZmlvX3BjaV9jb3JlX3JlbGVh
c2VfZGV2KGNvcmVfdmRldik7DQo+ID4gKwlyZXR1cm4gcmV0Ow0KPiA+ICAgfQ0KPiA+ICAgI2Vu
ZGlmDQo+ID4NCg==
