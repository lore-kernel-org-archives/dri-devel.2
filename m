Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34E0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ulTzua6G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1653C10E300;
	Wed, 30 Dec 2026 01:44:15 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazolkn19010005.outbound.protection.outlook.com [52.103.33.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 466DA10E300
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:44:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iz5VSatpRus17b7tgJ/hgyJ5MVtFhuKodv0SbXwLK05Jr3PZphX8Wi3TBUpfGsdwn+ZksK9xI3h+y6jlS3jBoiF30qwKC3rbbMFBdpP2gEdLM3wnPSF56nqVlj39HGZkp637MPbk8B7+n9AiSa4Keje9wRuHUQkHTIouVmBQERVA5dIHXeotb80D6mg2SaJibybo7pBnlqoeUDxz0U4TgoGvzf0qVdZvY9wXGq/Z6SUBEJl2KtmwQPDnIg74PmPtuOkWVDbzva3TKg4603fhlIYj75ArrMT1RVS2uGHLWfnGKGbt+a7cihCxpMvTDDQGdDH6ojjrtIgCpKkmtRzRtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Xva1rlQ26Hb/7Vpb5D98XaVZFd+YT8ehLrGz81NNBk=;
 b=KWzb4dRvSpf89KKqnHuwlDjTMT5oZonPoctcu5BweOT+1LJ9scWn1VCKSZ1M+TBehPI6bLGco6q0diFR7P4bLnSBRBUdCTSqUBAhaXbH14mdfovY+5QbsKidgbrOyQo20wEhurpecpeplimWQMef58QTg8B0mtq40GZv12r7b83KIVi1OVCTq9AHNL+XEabWe+0JVIpN9kYXorTqu1LyywoQOvUN2Wv/COLhCstTAbJZVxY0ZgRqlH6kjIfquyYlBLrMIaUcnbhlXYldu4Cg86ptk8c4kioWDMRdeNPwyR3rzorUVxSxY4SaUgvuEfHBRlUiJrE6+I+/88aNi7ESpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Xva1rlQ26Hb/7Vpb5D98XaVZFd+YT8ehLrGz81NNBk=;
 b=ulTzua6G8xWtVtDpgCA3sfqZhBALtI3DfXm6LSJEGRAoBlG6VhisZTHWYYDMDZMzSzPv1GEeQuiWtJUJHwh36TbvGt/ZST8OTMZo9J+kGiewnKluUsNGVFJ02EBKMHLzpHNlAB6KNk78ZWqy/gu5OTUVdkUJJpiobSvmCyBw9fAsIuJeqcL5H+iYehdthMNgsHnQ45JAMaUa8PC8sN57uaf21j6rCjTY4IN2u8XFv/gSTMbySzPNqxiwkZGx/MQoe9k3ZSrbz2GVRoWZsPtEZTlE3Si3iGF6q8jyCnYS6yjTAGpn4N+AtlUTMCyh7yuv6IrxWJOPYFK1u/40qKYexQ==
Received: from AMBPR09MB899807.eurprd09.prod.outlook.com
 (2603:10a6:20b:7e6::24) by GV1PR09MB5828.eurprd09.prod.outlook.com with HTTP
 via P2P; Wed, 30 Dec 2026 01:44:06 +0000
Received: from AMBPR09MB899807.eurprd09.prod.outlook.com
 ([fe80::7eb9:2d05:40a4:fa44]) by AMBPR09MB899807.eurprd09.prod.outlook.com
 ([fe80::7eb9:2d05:40a4:fa44%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 01:44:06 +0000
From: Valentin Porumb <qvalentin@outlook.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: Re: [RFC] drm/vkms: add XRGB2101010 support
Thread-Topic: [RFC] drm/vkms: add XRGB2101010 support
Thread-Index: AQHdl6naqlat3DB/G06ACDjsO7Z587d0NNUAgACZK1c=
Date: Wed, 30 Dec 2026 01:44:05 +0000
Message-ID: <AMBPR09MB899807AAAEA070D7D6DB927059AE20A@AMBPR09MB899807.eurprd09.prod.outlook.com>
References: <AMBPR09MB8998078356FC7E3E7D91BCAC48AE21A@AMBPR09MB899807.eurprd09.prod.outlook.com>
 <e4e6f112-5241-4248-9fdb-120c4e7fd0c1@bootlin.com>
In-Reply-To: <e4e6f112-5241-4248-9fdb-120c4e7fd0c1@bootlin.com>
Accept-Language: en-GB, ro-RO, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-traffictypediagnostic: AMBPR09MB899807:EE_|GV1PR09MB5828:EE_
x-ms-publictraffictype: Email
client-request-id: 1b085d40-4e98-4928-a589-2dcf92b83ee3
request-id: 8686b5ca-a97b-41a2-9e9f-08df661663d4
x-ms-office365-filtering-correlation-id: 8686b5ca-a97b-41a2-9e9f-08df661663d4
x-ms-exchange-slblob-mailprops: WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRJHdn6fEbQbmu31NKQrRrlvg6w8EPHgvQ6kTzfDTlDpTQK5V7DE3+QhxHJCgnpRPFN6kGXDS+P1tdBiFhByVBICWRVBO00Tb0q1bIjO/LWUC898Zow5H3Aur8AhrJ8EndAtlZeVINp9mpnyO/QTg8bXGXugSM5/Mk9dd/ieqOFEeCBULfsBQqU5gDx1ZKdBPqTZGZYOvqnu6JANibR/zITyZomX8k4babAYU85Bc/gl2DcqfbEPB4kibzoFwf5lOGVce2I8Sl+knbNS0frXHVwkKWlmwyZp+27QZFZYiDZNFrOTir12SwDp6ZFJ0oX9hneQZWnTyuAmQGxUq3IsRGrqUDnSa6CQMGY34BIBSe43t1iitDFkGH2LXTIyWILQ7NvHHxMHBgEmliw6w+TtOxyWxujjzXRujkhwkbUkp7o7SQNxFMFCI52E1FnsF/V/f+D/GNkkOoh7BzarLShruMWDGEWDfKTjJnW2vG+tPUewBk/DROqSlcF+Ifi3JsP06voaboraftnizARj39/nrxm/4LXuDCeAKAAyJ6JoZC5TO54m41xvOMWNXdC3JXSsEud0ETXRKxeOSQIiwK67ofu6k8g0Ya8rtCQXL5Xz6DVJXBxj9bk7gSDtJ1qaMeEKF/RSjZ0qojUfKk0KAi/f2Ibd8jvXa6d+Up2PC+Fm24tvf10UY7c+sSLHRd7yDaqIGcepS9yN8Q6MuLBDYmpPwQzWn8VzcdH/VfTB+eN+2wF4M=
x-microsoft-antispam: BCL:0;
 ARA:14566002|12121999013|19101099003|15080799012|15030799006|25010399006|31061999003|19110799012|8060799015|8062599012|261223233016899003|51005399006|40105399003|1602099012|56899033|102099032|440099028|3412199025|10035399007|4302099013;
x-microsoft-antispam-message-info: =?gb2312?B?N0x5Zm4vMkNSbUI4VVlCN0dNYkR2T1hYK2VRZnhYZmEyUXVZRXJoY1dyQ3NW?=
 =?gb2312?B?OEJQaStsMjBaQWUwTU5WNXpFNXU2SjE3cXBEZlBYcWRVNWhUT2VmZnBpcFdF?=
 =?gb2312?B?MEV2aWZKTDlYT01GdEg4cFo4Q3N4NWJ3enpNY0xDSll5ZElYRVlRRGRsR0JZ?=
 =?gb2312?B?bldCQlhNNjRaUGZTUWJIOVFjRUpaZnk2WEJFS3o1M1BCUmhtOEpyQ2VsU24v?=
 =?gb2312?B?dnd4MlEwRnBITTM4N0xlem1hYkZibnE1VmNxVW1BdFJmYmMrSmpYUGNreHJq?=
 =?gb2312?B?REJRRzYzM3lyVWIvWEk3TmxsSE9FUVU1STVpR2duODhnR0crRTdvWWdoK2FM?=
 =?gb2312?B?OHExaEw0UlBvcEh2dnQwOC9wT2NCS05rZ2M2K1dXSDlqR3ZYcnNFbFNRek9C?=
 =?gb2312?B?TmIrVXQ3RG1EVUNuclJrS0ZtWGUzRDYxUUZSVmh0Z2oyZDZhd0orblVsYXFC?=
 =?gb2312?B?N0k5cThsbE5acTBieHBXcmxrQ29xZmQ3TExxQ0wrQ0xlbXErMHVWY0w3TTFO?=
 =?gb2312?B?SnlXa04yY1BUQWliT01SeU5nZVJMNU9rVElKUjZzUFFLMW5Oa1NyamtXU3VD?=
 =?gb2312?B?QUxBaVkwbDNYTWo2STVQUlp0YkdnbVBjeTZqcWN0bmdMbVQ3UW5lSjBMdjd0?=
 =?gb2312?B?Y3hkY1FkdjdKS1I0enJkNVlwTkUzQ1Qzcjl2L2JXUzgzY1VwU3JoQXdDS3p1?=
 =?gb2312?B?NWszZGVSNWVGL2NWLzlDQ0JIbFdlMGxkTnhkbHdlZ2lENHNUTXlRVkdWZmRY?=
 =?gb2312?B?ZnpjdE5Nc0dsa3UxRFlIb1pweWRzb20wMy85Zk9udkRTd0E3MkRGWkpoZXNY?=
 =?gb2312?B?NXRraEI2QnNYNnY2MjIvcXBRVEtmMXlWQVVncng5TW1TNXA3NGl5ZnVQRER0?=
 =?gb2312?B?NkZFVWdsYVBNQUl2cnM4N0FKWGFOQkdxSUtVam1tMFUzZ3l0OGp1YTJpYkhN?=
 =?gb2312?B?NHdLWWc4djNUUm5OdjRFQlBxMGl2ZUkzVkxrRXgvTGJYUHVnZ2NOSk9HWHhW?=
 =?gb2312?B?cmN5TnBzTFZERzNFRFR3Um9tUU5hVDNOUUUzSnRERVV5bTU2WDZTaHBNOUFZ?=
 =?gb2312?B?cXZkbWozWGtpVjN1RkJ3UTM3WWEzM2VLNVJERnVlQ0NxWkdPRi8rUzJDRVJH?=
 =?gb2312?B?R3RlYmRCczliQ3p1NGVhVWE3U1JHbU1GNGVQNVVSWjJqT1pLUEJjTXJxNGtt?=
 =?gb2312?B?eWNsNmh4SHRqb0pDSCtZRFBLREEwaWV1RktiZkRwandQQm9taEtGM3cweXRq?=
 =?gb2312?B?VjBKemhoUVN4T01VcTNWZDlQelYvM0U3bGVTQWZ2aXJQdGxhc2hMMjlSSnIx?=
 =?gb2312?B?S1NPVE92VzNzM1B3MzdsUEdxUm56R1Rac3JLMThDWUlUNDdyTUlvc1ZUSHI3?=
 =?gb2312?Q?XNgS+jB62tlQ7Mpmx2i8kDA/K8LUU43Q=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?NnlPbkRZWStCZXVxWmdsdTAwZC91OWhBVGNkNnJDaS9yRnhSVEhsSzM5cTJL?=
 =?gb2312?B?UmkyTlg0YXIveHNoNUw4RlNnOXpwWmpDZG9iNzE1cTIvak1CaWExNEhyUmlU?=
 =?gb2312?B?SFFkSHUxYUFDd044ak1Tc2h2ZTY2Q281TVAxYWxtaFpDLzdoY3c2V0lMcTIx?=
 =?gb2312?B?ZWloalhMd0NOem1oelRzQVNLcm9uaFg4WWFvK1RZUGtJRE92L2JXTCt1SmtL?=
 =?gb2312?B?elBNRnRQMHdIazUvMnl4ek1aZDFkaERzallMbGhkWkR5VWx0UjBjSjJnMStM?=
 =?gb2312?B?dmRORnRBbWVSeHIwQzM0cUhVQkhtSGNFYjVIL0Z5NGQrUWhRUjkzZ3NjM21N?=
 =?gb2312?B?MWFHbGhTa2RZaWM1VzUySEVOYm1Hb05mOFRTbU9UcUdUZDAyanpwd0tNbzFv?=
 =?gb2312?B?SncweG9NWFJERzE0VWQvQnJvU2tkMnFrTVAwdU5hR0dFRW5zalU3cEFNemhE?=
 =?gb2312?B?ODEwQXVjU0MzT21TNzEvbDROMlBUNzBjU1BFbDJCMFhjSjMyNWlJQyttRmNK?=
 =?gb2312?B?WXMvNkRVTSs3R0U1bjRWTlZuV056cGxwa3d3dEhGRUJkMmhmYjdsWldlRnVR?=
 =?gb2312?B?eU9XdDVyM2RSWjMzcDJWRFp4c251UE55WVBPNWdwL2Y2OE4yUDQ5NDZXZVdP?=
 =?gb2312?B?d04yUU1ESWI4Z2p4NnVGdDlEUC9oRSt5M0YycWkvdE4xbnZhUU85UDRDVkJk?=
 =?gb2312?B?TXJOTWswWFdqeG9mWUMxQnNIaTczQlpwRUs3MWhyRFJUeE5XYURPRGh6RGJS?=
 =?gb2312?B?TnkwTUNBMlE0SElsVDZsYmtpWTh5NVV2SG5QZ0tDc1lMT21KUmk3Qm9BR0xD?=
 =?gb2312?B?N1I5M3lmTzk0alV6M2xWYlcwYVNxTzlXeHVPS3RkS2N5N2hSK1lhcmptOElV?=
 =?gb2312?B?K0dmL3lYdXBCeDNUSGVDWHlkOHJneXgxeDVHN2g1SlJ5cHMyVzkvTXdHdjVO?=
 =?gb2312?B?TjdrYk1QelU0VE5iN2h6NGh4TVR0ZFNyVWJ2Y2FyLyt5WDZseDcreDFxMzU0?=
 =?gb2312?B?RmdORWdiRG8xMU4rcVdZcXRCZ0s2eGVMMlVOdGs3TG1FRGI4bnhlSC9yUklk?=
 =?gb2312?B?TS94eTBRdC9MU0hzZTNjYStHSGpKY3NyYWdxWHVkN3ErTnVyd2FScDEvVTZE?=
 =?gb2312?B?bVJKMUgzUzdGeFlIZHdRTHI0L1FXNkJYZGlCbzJ1NnA4OGxSckxScnJnclhE?=
 =?gb2312?B?NjJpQjZ1WU1ZOHF5OElNWTNJSDRDTkk3VHc5WnZwSHMyUjltNitrUUx4TVor?=
 =?gb2312?B?Q0NOKzNYM0dmNGtIZ2toWXZqek5YaFRZSUxmOXFQWkNFQ0hmdkFuMjdnYWpk?=
 =?gb2312?B?MDNBNGRCdEJzTHFSUklLSGdYT0V3OVVZMHh2dDd6MEZkMHpqVXJGdVRWUzdq?=
 =?gb2312?B?Q0VyR0g5MGJ1cWw4NEtYV2ZkaVlDaGpHNlc3eWRtL3RPeURGL2orUGVHSUpV?=
 =?gb2312?B?MlFWS0J2b2YxQm5lOXZJRnFLMjFnbXBRVWxtZmNsbWhxYzVydmJ6K1UwY1Rq?=
 =?gb2312?B?WmdTa0lGR2xJSmJPZDI0TDZuNEkvdjd2TUxrVW8vckZvYXAyK2htdXAvNHFP?=
 =?gb2312?B?NmRZUktPa2QwdGNNRTF5c214cmEzdVlnZ1YwaCs2M2JkT1lKbGM0bi9nVlpT?=
 =?gb2312?B?Um5SMkFqT3p4eWZsQWZUSmdFclJHZ3J5UFl4UGt2dlhkOWhSaUR5M29HbkJF?=
 =?gb2312?B?OE9CS1A3Z3pJcFdTcjNqMXlld1RVdU1jOGttTTRxRDdzeDlZRk1VaVh1UllW?=
 =?gb2312?B?RmpNU1o2cklvOFJNTlhrNWMxZWtGcld2S3I1K2FBQ0drTDZyWGhXekRENEd0?=
 =?gb2312?Q?5T0Wh1AgAboJuGPxUHQ+SJakKRapUJEmaZuXA=3D?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMBPR09MB899807.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 8686b5ca-a97b-41a2-9e9f-08df661663d4
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 01:44:06.0036 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR09MB5828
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTG91aXMsDQoNClRoYW5rcyBmb3IgdGhlIGd1aWRhbmNlIGFuZCBmb3Igb2ZmZXJpbmcgdG8g
cmV2aWV3Lg0KDQoNCkkgd2VudCB3aXRoIHRoZSBmaXJzdCBvcHRpb246IGEgc2luZ2xlIHBhdGNo
IGFkZGluZyBEUk1fRk9STUFUX1hSR0IyMTAxMDEwIHN1cHBvcnQuIEkgYWRkZWQgaXQgdG8gYm90
aCB0aGUgcGxhbmUgZm9ybWF0IGxpc3QgYW5kIHRoZSB3cml0ZWJhY2sgZm9ybWF0IGxpc3QsIGJl
Y2F1c2UgSUdUJ3MgY2hlY2tfd3JpdGViYWNrX2NvbmZpZygpIG9ubHkgcnVucyB0aGUgWFJHQjIx
MDEwMTAgc3VidGVzdHMgaWYgdGhlIHByaW1hcnkgcGxhbmUgYWNjZXB0cyB0aGF0IGlucHV0IGZv
cm1hdC4gSSB1c2VkIHRoZSBleGlzdGluZyBSRUFEX0xJTkUgaGVscGVycyBmb3IgdGhlIHJlYWQg
c2lkZSBhbmQgdGhlIGN1cnJlbnQgcGVyLXBpeGVsIHBpeGVsX3dyaXRlIHBhdGggZm9yIHdyaXRl
YmFjay4gSSBkaWQgbm90IHRvdWNoIHRoZSB3cml0ZS1saW5lIG1hY3JvIHN5c3RlbSBvciByZW5h
bWUgcGl4ZWxfd3JpdGUuDQoNCk9uZSBkZXRhaWwgSSBjaGFuZ2VkIGZyb20gdGhlIGVhcmxpZXIg
cGF0Y2g6IHRoZSB3cml0ZWJhY2sgY29udmVyc2lvbiBub3cgdXNlcyB0aGUgdG9wIDEwIGJpdHMg
KCA+PiA2ICkgb2YgZWFjaCAxNi1iaXQgY2hhbm5lbCBpbnN0ZWFkIG9mIHRoZSBsb3cgMTAgYml0
cy4gSUdUJ3MgWFJHQjIxMDEwMTAgY29sb3JzIGFyZSBzYXR1cmF0ZWQsIHNvIHRoYXQgZGV0YWls
IGlzbid0IGNvdmVyZWQgYnkgdGhlIHRlc3QsIGJ1dCBpdCBtYXR0ZXJzIGZvciBtaWQtcmFuZ2Ug
dmFsdWVzLiBGb3IgZXhhbXBsZSwgMHg4MDAwIHNob3VsZCBiZWNvbWUgMHgyMDAgcmF0aGVyIHRo
YW4gMHgwMDAuDQoNClZhbGlkYXRpb24gc28gZmFyOiBjaGVja3BhdGNoLnBsIGlzIGNsZWFuLCB0
aGUgbW9kaWZpZWQgVktNUyBvYmplY3RzIGJ1aWxkIHdpdGhvdXQgd2FybmluZ3Mgd2l0aCBXPTEs
IGFuZCB0aGUgZnVsbCBJR1Qga21zX3dyaXRlYmFjayBzdWl0ZSBwYXNzZXMgdW5kZXIgUUVNVS9L
Vk0gd2l0aCB0aGUgcGF0Y2hlZCBrZXJuZWwuIFRoYXQgaW5jbHVkZXMgYm90aCB3cml0ZWJhY2st
ZmItaWQtWFJHQjIxMDEwMTAgYW5kIHdyaXRlYmFjay1jaGVjay1vdXRwdXQtWFJHQjIxMDEwMTAu
DQoNCkkgYWxzbyB3YW50IHRvIG1ha2Ugc3VyZSB5b3VyIHdvcmsgaXMgY3JlZGl0ZWQgcHJvcGVy
bHkuIFNpbmNlIHRoZSBmb3JtYXQgc3VwcG9ydCBpcyBiYXNlZCBvbiB5b3VyIGVhcmxpZXIgcGF0
Y2gsIHdvdWxkIHlvdSBwcmVmZXIgdG8gYmUgbGlzdGVkIGFzIHRoZSBhdXRob3Igb2YgdGhlIHJl
dXNlZCBjb2RlLCBvciB3b3VsZCAiQ28tZGV2ZWxvcGVkIGJ5IiBiZSBtb3JlIGFwcHJvcHJpYXRl
PyBJJ2xsIG1lbnRpb24gdGhlIHByZXZpb3VzIHN1Ym1pc3Npb24gaW4gdGhlIGNvbW1pdCBtZXNz
YWdlIGVpdGhlciB3YXkuDQoNClRoYW5rcywNClZhbGVudGluIFBvcnVtYg0KDQpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQpGcm9tOiBMb3VpcyBDaGF1dmV0IDxsb3Vp
cy5jaGF1dmV0QGJvb3RsaW4uY29tPg0KU2VudDogMjkgRGVjZW1iZXIgMjAyNiAxODozMQ0KVG86
IFZhbGVudGluIFBvcnVtYg0KQ2M6IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNClN1
YmplY3Q6IFJlOiBbUkZDXSBkcm0vdmttczogYWRkIFhSR0IyMTAxMDEwIHN1cHBvcnQNCg0KDQoN
CkxlIDI5LzEyLzIwMjYgqKQgMTY6MzksIFZhbGVudGluIFBvcnVtYiBhIKimY3JpdCA6DQo+IEhp
IFZLTVMgbWFpbnRhaW5lcnMsDQo+DQo+IEknbSBhIHN0dWRlbnQgbG9va2luZyBmb3IgYSBzbWFs
bCBrZXJuZWwgcHJvamVjdCBhbmQgd291bGQgbGlrZSB0byBhZGQgRFJNX0ZPUk1BVF9YUkdCMjEw
MTAxMCBzdXBwb3J0IHRvIFZLTVMgcGxhbmVzIGFuZCB3cml0ZWJhY2suIEkgbm90aWNlZCBJR1Qg
c2tpcHMgdGhlIGttc193cml0ZWJhY2sgWFJHQjIxMDEwMTAgc3VidGVzdHMgYmVjYXVzZSB0aGUg
Zm9ybWF0IGlzbid0IHN1cHBvcnRlZCwgYW5kIHRoZSBWS01TIFRPRE8gbGlzdHMgYWRkaXRpb25h
bCBidWZmZXIgZm9ybWF0cyBhcyBhIGdvb2Qgc3RhcnRpbmcgcG9pbnQuDQo+DQo+IEkgYWxzbyBz
YXcgdGhlIFhSR0IyMTAxMDEwIHBhdGNoIGluIHRoZSAyMDI0IHdyaXRlYmFjayBzZXJpZXMuIElz
IHRoYXQgc3RpbGwgc29tZXRoaW5nIHlvdSB3YW50IHJldml2ZWQsIG9yIGlzIHRoZXJlIGEgcmVh
c29uIGl0IHdhc24ndCBtZXJnZWQ/IEknbSBoYXBweSB0byByZWJhc2UgaXQgYWdhaW5zdCBjdXJy
ZW50IGNvZGUgYW5kIHRlc3Qgd2l0aCBJR1QgdW5kZXIgUUVNVS4NCg0KSSB0aGluayB5b3Ugc3Bl
YWsgYWJvdXQgbXkgc2VyaWVzIFsxXT8gSXQgd2FzIG5vdCBtZXJnZWQgYmVjYXVzZSBub2JvZHkN
CnJldmlld2VkIGl0IDopDQoNClRoZXJlIHdlcmUgMyBwYXRjaGVzOg0KUEFUQ0ggMS8zID0+IGl0
IHdhcyBhIHRpbnkgcGVyZm9ybWFuY2UgaW1wcm92ZW1lbnQgKGxlc3MgaW5kaXJlY3Rpb24sDQqh
1jUtMTAlLCBpdCBuZWVkIHRvIGJlIG1lYXN1cmVkIGFnYWluIGlmIHlvdSB1c2UgaXQpDQpQQVRD
SCAyLzMgPT4gaXQgaXMgbm90IHN0cmljdGx5IG5lZWRlZCB0byBpbXBsZW1lbnQgWFJHQjIxMDEw
MTAsIGJ1dA0KSU1PLCBsaWtlIHRoZSByZWFkIHBhdGgsIHRoZSBtYWNybyBzeXN0ZW0gcmVhbGx5
IGF2b2lkIGNvZGUgZHVwbGljYXRpb24NCmFuZCBtYWtlIGl0IGVhc2llciB0byBpbXBsZW1lbnQg
bmV3IGZvcm1hdHMNClBBVENIIDMvMyA9PiB0aGUgZm9ybWF0IHN1cHBvcnQgaXRzZWxmDQoNCklm
IHlvdSB3YW50IHRvIHdvcmsgb24gaXQsIHlvdSBjYW4gZWl0aGVyOg0KLSBqdXN0IHN1Ym1pdCB0
aGUgcGF0Y2ggdG8gYWRkIHRoZSBmb3JtYXQNCi0gcmViYXNlIGFuZCByZXdvcmsgbXkgc2VyaWVz
IHRvIGFkZCB0aGlzIG1hY3JvIHN5c3RlbSBpbiB0aGUgY3VycmVudA0KY29kZSAodGhlcmUgYXJl
IG5ldyBmb3JtYXRzLCB0YWtlIGEgbG9vayBhdCB0aGUgUkVBRCBtYWNyb3MgdG8gaGVscCB5b3Up
DQoNCihpZiB5b3UgcmVzdWJtaXQgbXkgc2VyaWVzLCBjYW4geW91IGNoYW5nZSB0aGUgbmFtZSBg
cGl4ZWxfd3JpdGVgIHRvDQpgcGl4ZWxfd3JpdGVfbGluZWAsIGxpa2UgYHBpeGVsX3JlYWRfbGlu
ZWApDQoNCkkgd291bGQgYmUgaGFwcHkgdG8gcmV2aWV3IHlvdXIgd29yayENCg0KWzFdOg0KaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjQxMTIyLXdyaXRlYmFja19saW5lX2J5X2xpbmUt
djMtMC0wODVkNTgxMGY2ZTNAYm9vdGxpbi5jb20vDQoNCj4gVGhpcyBpcyBhbiBlYXJseSBpbnF1
aXJ5LCBJIGhhdmVuJ3Qgd3JpdHRlbiB0aGUgcGF0Y2ggeWV0OyBJJ20gYXNraW5nIGZpcnN0IGFz
IHRoZSBWS01TIGRvY3VtZW50YXRpb24gc3VnZ2VzdHMuDQo+DQo+IFRoYW5rcywNCj4gVmFsZW50
aW4gUG9ydW1iDQoNCg==
