Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A2B606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 16:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW0HxqbI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A549510E4B0;
	Mon, 28 Dec 2026 16:53:18 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5298210E76B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:53:07 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSFkah51676704
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=; b=Ez4ffxwr/mGoi7bV
 Da8BtotFZtPinqRXuBhB2q/j7wma137ZNJ75Asw93QcVm2Rj829mZgEvWHI3pHUz
 XuHBYQfrYr2X+1Ji4m+pVr6Lo7h6kw2ti2GumVTOr5VFYTJiiri6bBVNTTowA+a/
 FvpYz1kKpdyF6wDCPEiN/eMOzN6v9xI0DZ2OoGlzJID/zW6dc3cdc4mcIDZfR4Pd
 0L68yCLFqHTxvUKs6mnSdGiJW6YYrfhriFatyXvjX0lZcEYcJZaNiSyiQHl9aPTe
 /ByWPDzp1Omsoe5x9N8tpHmOrnHRbuLpJhtgoyoV9r4yZQ2I9i4gkUnrnWjZ0RTP
 rv8H3g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn0ync-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 16:53:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949b0d322fbso853895885a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 08:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798476785; x=1799081585;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
 b=CW0HxqbIOIwqzMMdIB6Gjd2Qnphr6WgDYmIx0ez5bvmB0uJVldx5f9k6OFA74Pq+7V
 QY10v8uwfQTGmnbkuxDwwcR6e4Tp8UXCtu7J9VtwPQIiuyYN+CfhFVjQE8oXhrQ08Npe
 HB+cQ6ae0T3TgqwpK25xZ7CuST998TZzpqyQfwPDrB6bEgWCdyHguah1P49emWwcwro3
 RgRoM0ySFxNdpCkSDrrx3Qlhy+iHgrQwENSgnwlGNLwOwB+U/+ny3FU/BN1KVB94GN+4
 uYQ5coiDYrLulWxHQ1kIeN4qdx7HDtyN4bWkOdsvp9dmDUABYNdoZU7Jhke0LGfOyWly
 ATIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798476785; x=1799081585;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
 b=fqVCUCfr6Vq9CShHtcBTJLO9yBtcW7zDTWke6pep7q17VkxYWq8WNIns9OkP4uGX1h
 844/j00Zzif5eiaFQXuMlF1XZYrDtAxqKNwDKK2oqKND+7/M1llqTzc/QO+2o5HGudML
 bLDGemTxHr8me8n38OT3eFIUpN83aevBSPuzm9NTiW1ZwyipzOEMt6KX3vhtRw+foClo
 YyNqUFBDjjlZv7tDkzglRZefiZYIHX9FxDDFRHR47ax4Flmiqnezgkvuq2ywfi4cTEtQ
 SdYCTNL4bhuTIlaAWDvfr0tQeaqr9I7ZdKbP3HOS6J5mTdhuspcn08qpLI4e5gkrRuD4
 20Cg==
X-Forwarded-Encrypted: i=1;
 AL+hErEZwvGjyYy1uczVYt5kYX+SxeHIbdEV7ptkODXQcF6qhIr2xzYifxCUSVXNwzOWm1EcfvYeK7sAy/g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHeLFsYf9/KANB7qmrxy6z7XGh940zXHh/8G6mKsIMOaVkfOojC
 pt/tgs1ggpPC87YaY7K1l4rSpURInGB/Bd9uUQLLHXkSNd0OYTAZcr1Au0F9vfBqUyyU9th4orw
 3p0K4CWWMeW2arwzHMb8DDD1tluwLBZa4qmh1Z8QJy2UoAgY8pukVGvpc8CUjWCO2sWnzDMQ=
X-Gm-Gg: AZFdTZcsgrn96h5MFzEUdS2mzrtGaxtI9NPhQ275qChPpYJY4XPWzjajJDDuHDHCPS7
 W8A8mk4ZCvtiKkJsvVBgPVZ47ogdinNMNiNZKuFpIXITwVPqEJn0RvvMAVtNQbG4AsZphGU3y8c
 FBdnkVlpavpkA0ABjnOT9Qa7CvrGPqnBlJJ+9V1hEXnNHa+n9Khg2bEynH3c9pDl93tDOLWNjmw
 v2KsbLu1IJSTE0rqtPduvrjDw5jfIok8C/IqeYKnDOsGMdrVN1dVQY0ymd+6BsjifUICvp0iiIZ
 jOg0rYD319Y2wrw/fUhFjpNh56wsKPMnRsarYc99PnJNmkgZo7+2qhTvIhbbT0eEeFmZFPi9Y7t
 /LrpTs8hcnrpzKst7aezymumthEPP8EL8J2x6CiZef2tzsAWBhEfIo8Xz3Az4clyoKhGKYxzQTs
 CLerhZm4qH6HQn5vDKlp0doMzBW7wjz1ZbhHfxhOrm8lPdQwaJm5WOxC8NfTjwdkawban21ywUM
 FXjwV8=
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id
 af79cd13be357-9562c4db86cmr2770766185a.74.1798476785428; 
 Mon, 28 Dec 2026 08:53:05 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id
 af79cd13be357-9562c4db86cmr2770762685a.74.1798476784927; 
 Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1413a3713sm35413626f8f.11.2026.12.28.08.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Date: Mon, 28 Dec 2026 17:53:02 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Jianping Li <jianping.li@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <azKT7rGR28l-BUPo@tern>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX1KYqtXsth8/k
 ifiaOKvKEVHEqfK+TpysVpJaRECxcrKWurYbA8aMyzQK4OaYM67TTRZA/cBDbQpn0OwhKIHziZV
 UXC1GAJpVobI2ZDct9l3NbAfOHgDuJWDYnIBOseDjrUt92y8Nu63eJRVPR+4gu8K4bXGcu1TLI6
 qdVvubP6ZeyH0uTfJhjzWq7xMOJiNSwAgr9ChO07cKMCpcoEBjaPfVcstVPzBA32XgVEtlz+0A2
 CpMqAA2XjBfiO747X2LL8quJK5xBGt3YDc8J/kWjZkzpVxahSSDw1p+pT6nm3t/ow4Tj7fk4WNW
 mwc1hzHr0poPXWZULU/+XpL5jnLiFELK9tsCpjqGlfNS0H/9IaXfM4yET9SWOPjwfpSeJUUxbwb
 tOkHisS4eQK/6LsycxI8nzUsqnOxZKm4pir8zuojbKIqbGWrzq6MnRHyt8QNd018YNi0+q7UJz6
 HgGrdMxDjE8a9LRo5Cw==
X-Proofpoint-GUID: wxBig0vP5fxVqsM64mQzRphPv7WpLPbh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX5P972DemPNbd
 LNEWxuBEXAsKrkx5vLzLm5xLZwgjd4d5fqXT03ZOfCw1L4ZwbaYnGeX3556fOa46CikK6GTupjP
 jdPr/4a4/QE2FaRlDVRciG6q1xT4Mg8=
X-Proofpoint-ORIG-GUID: wxBig0vP5fxVqsM64mQzRphPv7WpLPbh
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b3293f2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=G1Z-9kc-5AjfLdkYsBkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280066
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinayak,

On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
[...]
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
[...]
> @@ -252,6 +257,7 @@ struct fastrpc_map {
>  	u64 len;
>  	u64 raddr;
>  	u32 attr;
> +	u32 flags;
[...]

While rebasing this series on v7.4, I hit a conflict between this patch
and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
fastrpc_create_maps()"), which was merged after you posted v2.

Both add a "flags" field to struct fastrpc_map, but with different
meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
while this patch stores the flags from userspace in it and compares
them when looking up an existing map. The two uses need to be kept
apart, otherwise the comparison defeats the fix in f116b7202308, and
userspace could set the internal flag.

For my rebase, I made the lookup only compare whether the maps are
regular or extended, and only stored the two new extended flags from
userspace. This is only build-tested, but I can share the patch if it
helps for v3.

Best,
- Loïc
