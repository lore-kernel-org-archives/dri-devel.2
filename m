Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6FD606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CZ+HrOWW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 376C210E12C;
	Tue, 15 Dec 2026 02:42:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAB4410E156
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:41:53 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEN71Lb1319693
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=SWSHJpXNmDjcrg6GdrkvvVV4
 68MZ/tF/EpYef1s5jlo=; b=F7iJEwe6GtfkSbgHpcVmJAlJvbakoCK4IUTBjqyL
 xvJI8HRl1Lo0y5zBBvlZYbJMFCvoSvWoo0PQTd1XuXl/c0U1npwRTzeU1qcWPbRf
 Dp0Ct+8b+QJ8bvN1Y+xWutcWOzpPB8P7HcjUlmnUo3o0m7gN3BHCejqyawUwgOBq
 BFOfuPb14kWN4LO7WKFJBZoM2QcfoP8GtShjoFc68QrqNE8b0Jxty5miSVrz0ygk
 qc5bIyVoVNFEqLX5ifcyxvWPz8Ch0GKDpBSKzFxKJQGAbli7L2LG6wVWf+gco6qG
 ZqEUYEnPy+C8PHS5vSxurNUps2YgeA3wakI2xfACfjsixQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegckhmg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:41:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so259305eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797302512; x=1797907312;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
 b=CZ+HrOWWtj6UxUaEhR5UGrP9ajCZ5++/LEVDFiSuMeI4TajeIa02+fmqo8/13AKZNI
 3wZcI7kVAV7vbob8a5xYaQnGJTnMf/RcCM8ITbgm1iR8GhAKjqiy/P4w1PWCJ6N7+4ea
 pjpZeUnvQrg9J9aGVvE+7p7ZrG6ZNn70iBTjI6HzUvY428U4BNNaVMz6dSsa2J2c1XSs
 c1dHmXNNBt/JMjPsXAN3iO/4Bk1vDvwEbvugdJJ9f+2J+I4zBLqzu6jg1oso1X4lVZ0s
 Z3dATn1yrRdbp+607XoFm4esUjtM2kUtEIYkJEZGcrSYAwD3K7mxxxvmaeOnCVYqFfT9
 LnnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797302512; x=1797907312;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
 b=tnGXmdLmXijN9otJUAin6ee/8UEjbFSEpU7lMHHxsBg4mgHYzQ3lV6dG87BEnNEfNP
 SzRxVoZZ4JT2SFTBnHR4+JHn33A5gKUFcTjAC1vfGyr/Ur4M8mwagQuLs96UjyXvRcj8
 d7wp/EDE6pgBluc987Q9dYSqBDYXMCxhnOUvij28rk56bojtuPgWwNTDPlpnreR3D5VN
 BzWauhMNzPg9PLwV9JZZJz85T+oJamQkKZ9Tm6MLNAaWQ3iDY42SqLEm33+6jhu9AlEA
 aVAAiALuhPCWhVg7FO11Ei2VeTQ6G4yZkZPI0/UHWzCrv9bCZ+41hpls95RcPJO+Ofvn
 Wlrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGIthRgDRyOIdeioIYe+nO7XQyGJrYOCB5xhvV/cagi397ZtNpULIQsDB6YSJCYn4ImS3H9U7cmsns=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG4Kt/9Be1MEdNQEUzAhtjdwairPe4LpKYWAvv9DVawfswSjB8L
 +FWSzokgeVHF8Fpbtc22/cHRriyZWTWuCRExOgYJJi/T32njlomUCf3MXJhjNZ/Ioudbv72X4XN
 +V05Z+784bXMWpSNTDtnnxxuK8YXFy+cmg6EPsSmMTHH8t1a5DonmZPLsV64U+GdO1GXncOQ=
X-Gm-Gg: AZFdTZcfYO96XHJG2JLGdNI/stugI10wjaa0+V5vQ4cpW1DsQQ9kFNwQ7yVyDjmMjAm
 XXdsvJgCxDbiNsbgc7P5AIWz8uJbPJszqVSO6ZelJ/Xs5hRLZ/GS/Y9L2N70D0Rfqv7CjqoQYKr
 06fuTLO2LUkAwHw04Jp7auJCPRPn3UOEeQE6HkqMwA00vpC8sX+D1uloteCOoTEJSdMKr131vCo
 sGne/x/ZLSsr49t70glEUGr1BBEcxcEcmVbvP5yPJOI7bQX7wVKj5+5GF8Pmcb0BD5Ewykxkl1/
 7Zkv4iNNoNGVxm5iMnJUxfhcGJWrEBGJg2pUenl4dMAUW6ka+f8ZGhDmGteTB3Dc0TnBFEb6+Lz
 jHKThemlSXwxiC709dal270mlAjGVQlaf2191SJYh6mPnj2/SX+TPOOyn7Md7atl3lvj9FIMRq1
 4E/CRgu/xb58gFPy4klgD6AQxKX+KPUr+HKAKOGpL2
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id
 5a478bee46e88-38a4036a0d6mr970283eec.0.1797302512343; 
 Mon, 14 Dec 2026 18:41:52 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id
 5a478bee46e88-38a4036a0d6mr970239eec.0.1797302511772; 
 Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3c38asm1690641eec.21.2026.12.14.18.41.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Date: Tue, 15 Dec 2026 10:41:42 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCo5iu8zVS-Zsf6@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Proofpoint-GUID: gp8_p5S25JbecOfIo7OMsaLsIJ174OCG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX6ZpQsPMx4s18
 sfxnekI+X08MkN4TYs8y81j5pAVFgn81QOvLluY3bj27tz2nOfDhmVkVaBzka2jsJDBouh+BaTe
 3CdzhhGzt2N4LawJDCOPU0AB50OWw2VLYzF5UTezT7jtpfCU8sI1JEB7XNb3ZUjUPfQIb3bprKn
 h9c3pDMr2DNlgGmCib0OsIUhQJLHJAmfSWb7HghxMhTKV4wmO6KWdmseuSqrqvx8eMCVHmUNOwm
 j4LnGUHP0x2BhgxQKLBvzI4PB0pSKUpz5y5EATde+vkNob13jLAAGVA4kqOmy5lMmfk88+8JWjz
 5rolxFLD51CkpEA1RPHmHeUVjPrum4ZvzHbDJmSBrqXxX1WMAuCllqU57ik6oyw4n/ThF1fj0ym
 IgcdpFAF9XlSswYLyJW1jV7jIdrk+xq8wYAgBwWe1v0oAFWvxlF2dpQTP4ehId6hqKl6LZdHTwk
 Q0np/cf0lPFcuWUH8Ag==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20a8f1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nycW31lh1GQdb0rw7E4A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: gp8_p5S25JbecOfIo7OMsaLsIJ174OCG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX0i5NuR1GNGL1
 Q1GmYPfG2u1vW7A8QhygFx7m5ReXJhpt4nJXMGxB1cCDsRk71Lz6GMAxvzeIUcrdCBT/wnWLJpJ
 fP/iexQpdfmOOcwKxq5NmGNbslIJkXQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150010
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:01:21PM +0200, Abel Vesa wrote:
> On 26-12-14 15:17:06, Yuanjie Yang wrote:
> > Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> > with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> > gets the generic delays instead of the conservative defaults.
> > 
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> Append the EDID to the commit message, like the latest commits.

Thanks for the review. I'm going to drop this patch in v2, as
discussed with Doug in the other reply on this patch. The EDID
behind CHR 0x408c is just Chrontel's default Boot ROM image, so the
ID doesn't identify the panel behind the bridge.

Thanks,
Yuanjie


