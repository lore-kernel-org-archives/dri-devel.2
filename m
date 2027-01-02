Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA344606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 15:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QCKCSh2y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DwdKJNUq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A2F010E5DF;
	Sat,  2 Jan 2027 15:49:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCB2B10E065
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 15:49:31 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 702FQKge2186395
 for <dri-devel@lists.freedesktop.org>; Sat, 2 Jan 2027 15:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=y9ciuktXX69kPZLskCxO6w+4qtVrC7QZfPN1il20oNY=; b=QC
 KCSh2yQSTtEJHjP+hqNutyQvn6Z3qGga+ZPCq1sRY0aXllTnzZ+VcXkYdSwxWDXf
 VumuGWV55SSKQdAHKqoBSaUXbMKdIsLCGKZbdYC1MivEJUEPWP5GSUSeCUorSNKQ
 kYCr9bXHpIk/4JXY2i/vf9oXvXLcT6xQZRL9kMESj8DHtcQRQTTImiQZzAsdHSHe
 JM69PxUpB7vBJoDkezyuR/s8hiJzRvjHbFaYl5tCdKWyq29H+ppnRNYdry4XyAa1
 x4ahj4MGfzSAySoJPSf1EHaIT5JNLEkw8wM2BY4QEp3ObYQmsEaTeFJicwF6kEb8
 7WvzrJlTQZDQu0sR74uw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsf312bt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 15:49:31 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-6804505ebe2so14282736d50.1
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 07:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798904970; x=1799509770;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=y9ciuktXX69kPZLskCxO6w+4qtVrC7QZfPN1il20oNY=;
 b=DwdKJNUqiXm/FhQvTmHvk/ifn9EChXTzxGzxEmX/KEu1pSRlsfVI8QRi2M8xIbglxf
 DLjfChauQSNqSt1oNDbb0BnIcoZzp99LzO+t2sTANcpBqq87+V35QIdYkTvHOHo8JVUt
 kMx//KTyz2i9X+9PKJAz1RzMD+8CAfncSaT7yyn7jQjjZR5I3IE8Au89BPaqKXtnDNZn
 YB9BA8/HrHdVa5Wl2j42KTifw2uJSsg9AnAl6JmjBpM8u/3y4BUTzfY0VPHCEqefMaTw
 65OxYfG9uYsG3HamLZ/XlmPy2jEkdu/bU64MZ+psb7mx9LHBFxty37m6HJO+3Dj90VsD
 NJSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798904970; x=1799509770;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y9ciuktXX69kPZLskCxO6w+4qtVrC7QZfPN1il20oNY=;
 b=YxGGfi14nX645rW5WLaahPrR+qq/Umv8Qy+FNS6LsvBz8YIuC7U4KJOLsJgTj8ashg
 Yl/4wrqkBsoaP9Atc7PMzU9+7xOGV4Z5ASUJ8oGcG7E8Bp77SwkWBanod6R6HCurcV8H
 7DkHjDxNGK+cciYB3CDz5yRNgQ09/PszggILV9bmj25RLGadx+6LpkZPpw6pANoUH54l
 b4Tcpai7hMeTuSrsUJHs+yRi//HhIYubEFv1CpFTrb0ud+5ukU6bZdXQnCr36vib1mUM
 zHy5qERyRzJfAyoo2GOb84BJ/ddJXy0kXXzbQhUkFtrA7dgJlTc6ihGfnsCP06B2TCH3
 uONA==
X-Forwarded-Encrypted: i=1;
 AL+hErE8lnLNLcfE80gs9ZYffOjKndG8vl3l18nf/liAhGkU/TMpjUFn+ie/SwMOD7HCz6IzOB+Zd+mFQDw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHnkCoP90FLukZjOGNyM6WKzpvnT4nxjuyOwN3Vx67vQcFDnwz
 d06oujwfeQzRgyhVLTuDJ0hhkkeyQUHaJCOuzaieFiJMZGaHLbo9nGiNtmKgwopUIvh8tdNcBCl
 FItA6RYhgtmip0cspp+FASPVj/9Bqw99sdcBjQyo0aiLlDjX+cJs28KGa+MEJSZB9zrL7C6E=
X-Gm-Gg: AZFdTZc9iW/vRk8zl4LOmcWeJacAzWrrR19xBihYGWUTjxRJ1n7SUJDi3XCsOvud3OU
 255EhITz1uWuKCZFr1DSgCxeS1SEH19O1+mla96VBKUW6Y2X4AViKBWTat/55dDHiPvrY4UOTR9
 wstQxt1SemR/Bx/na4zArVfsq90hm+Yq27W56bRq3AeTn9Q2z4d2P+vI6EjlZaDlN6uX3QJnX2C
 jJYhB/XCjGmihXOBUC7BsuU9tZkkLEtyHrrAqC5Z7vB7Y4/6ZEXpGxXu4ZRp8tObPkDVXuKoOFi
 dvCyhf9rh3kdqlUgbtm7U61duf/HzxwbBPeHqvyBrjYV8KNf2KGWOweGkRPOA7ADGQcG1YyCUY5
 uO0fASxRZf3qCWju/YgB6FaYOh/lLo8zdNP07o2oi/uslzw2FKLZ3BEz2eSjxG39w3+WD5dC3DY
 6hk4mZI2MQxk0h7hkpkECDVsv4rjImJ6SckWFBPFbn+G8PS/kotfvAfLedvA==
X-Received: by 2002:a05:690e:484b:b0:681:e48f:edd6 with SMTP id
 956f58d0204a3-68208c70fc8mr7454469d50.42.1798904970278; 
 Sat, 02 Jan 2027 07:49:30 -0800 (PST)
X-Received: by 2002:a05:690e:484b:b0:681:e48f:edd6 with SMTP id
 956f58d0204a3-68208c70fc8mr7454457d50.42.1798904969627; 
 Sat, 02 Jan 2027 07:49:29 -0800 (PST)
Received: from [100.117.202.52]
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681ee1bb648sm18270459d50.12.2027.01.02.07.49.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 07:49:29 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] misc: fastrpc: Fix dma-buf use-after-free across
 channel removal
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 10:49:23 -0500
Message-ID: <179890496341.1167671.14031374895907924702@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: eRRmvAKW3s_i84hwQupVabvedAqOx7Q4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA2MiBTYWx0ZWRfX12oo3U1pS65Q
 dIkKwCuAPnuYIeEdfT0+vEM3oXdBR6Bg84bCGfcAp7owksPrDOH46QeWJal3N6QKDYNmXklQ7gK
 E7IkY9PXLGKWM4S1hvGPp1M1+rShp8kxhnG7T8GcuMfCrS+Xg7uGhqtVi97vz7wNhaqgfyoZd82
 iqNVtBfhBjUsloFcCZB5Gi8y86fAbfXzqQDo9NLdxHOXPH9hlUGv3ODOTOW7kN8mWGDlv1uw3/b
 I3INDtaeo+5W1ntQx9GvmQBfmqDCQIt1i91Zkef60rto8Egri2fB+dWjFBIoTpWBfn0M18QefzV
 8wIpFWO9HYXa4UZq4EkppSvxWUGDCKmeCmOFicBwBau9IHftMzbIU69rJ/Rn/fuN5VMIEyVJelv
 v8ZlHzzAiwdZcvOeGp75xgrpvsKM8AHXbxhy/HWeoR1jMD6Uui7hGTP8CAOCTCZfpXtu1I2x+Fj
 IaeA/u9nnpQznXU0J6g==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA2MiBTYWx0ZWRfX5+IRZGt4GBAI
 8Z0YWuJtXZuKFrSfM9XCc8QSSKHeFH75f7seL2PhjNso2wx0eTTXWi/K/qrUL/U9dlHhjk9ai4V
 Zg1hRcFu8SlHm8HU3gffLTaPODdgVKY=
X-Authority-Analysis: v=2.4 cv=INSXmQvG c=1 sm=1 tr=0 ts=6b391c8b cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=j4khOyKPEHtQe6EYbfwA:9 a=Epx66wHExT0cjJnnR-oj:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: eRRmvAKW3s_i84hwQupVabvedAqOx7Q4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020062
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Sun, Dec 13, 2026 at 10:41:36PM +0800, Shawn Guo wrote:

> An exported fastrpc dma-buf can be released after the fastrpc file it
> was allocated from has been closed and its channel removed, e.g. when a
> fastrpc daemon closes its dma-bufs in response to the remote processor
> crashing.

[...]

Tested on a Maili MTP with next-20261229, with the context of two hunks
in patch 2 adjusted. Without the series the kernel crashes when dma-bufs
are mapped or released after the file is closed or the CDSP is stopped.
With it the crashes are gone and fastrpc still works after CDSP restarts.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Maili MTP
