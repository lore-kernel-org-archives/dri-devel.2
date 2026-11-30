Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE7A606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzLEPpF1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QdR/zr62
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48D0010E149;
	Mon, 30 Nov 2026 08:01:04 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75FD410E0E6
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:00:52 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GMb31713815
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=; b=IzLEPpF13qSfmA3E
 71rAmWRib7NESBLmBSFW22nnpLULGnJ6wqYI5/VC7vzo6lx3A8CGWsBW47jpGl2g
 T39ubepjvVbD3UhDpEHuPSgAY1xGvoP6IZJ/QU1/6M6uMKycUA3UVtqk9jm6uqPp
 4W7ZSHnPYulnz/m08OXSzzSizguwUI59hMlky9nMlg13ZST1uLjHkSmAOvXaZVpp
 OExKTdCyzgxCvKlYCtARlzD9lh/KotgJri+ZLR7WXjz3fmA+Ez8sg2eVvmJMQPIT
 scjacjm6HL7D40nFYxlqM7qxW3XDKdy83RIW9wOPydsMG1KKeccyctrDvg5aJfts
 XtzjlA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q6359ma-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:00:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949d87937d8so44913285a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796025651; x=1796630451;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
 b=QdR/zr62PJ3XCuIXrAd1RUCIFUOkJKk1QfxQxMXiSKElDCsokHpg09TLbpcceP2tCq
 jbiS/dN3Z+ZMNOsSQOuavIurRKkoATHBcjEM3O8CyhNL4NtxyEkLsjzjnUb8sDXLL6SJ
 pVF70GZW0nLbapSjl+J1QSe65eq7D+tniP0QZ2f3KXImrJxX77KnFMCrBfv6/aGi1j1B
 Uv4KBERvCW5OHYLgEWutD4uSe0oa8N2/54dCkpllT519ya5v5lziSvlyS5IJ0p4mijnI
 rL5zzeGkiaBrP8Vo/RDm+7s3375Jea6He6doUUpxBi5wRz2ofqfrne1f8CXD3iPCtoFc
 IA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025651; x=1796630451;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mIM4LL8KnRiLUv6n8QMgVF9QinPTXPCzGEp5J6m8v3Y=;
 b=J6utZ2Lq2qDavDdhEgR598zLX3AL9sXpyAzidyVhZh7yUw+gDJbFgFyGdTd55wgkJm
 DNdtsCi8q87PJB//MV6rFWX/ZAx+Rcv+tw/oWTb+r2Zz3J6LN+EQrz6Ci4QF6cCdqpHs
 LvgQfJPpSzGm1vDN4e1C6J4D4pGwtW3eJDaGwy8j3icrwm5jSF46EdTg1sdkz7t0eT91
 Z/xsctTGrzcEY/wXf0ZaG+rvV+f5fAV7bz9H1oL2+KgiQPxeDWmPnyhXrawAZZogyJ7e
 5rzxv2Yn5U4GndD0CVDseZ4XUvC/TB3jtUrFfia6qzHLV33XffXZfzlqYzh4xmslELbs
 Yeag==
X-Forwarded-Encrypted: i=1;
 AL+hErFStkZd7XIZO1zjZz+6p5ZHiEAwNgaj/WpVVuMCFC5kPU/QEUjRYv7zDmFw23ZS++OLFKgni4WjqLg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/fbnXvnnT0t0qozL78p3c4JLaTMPgmF4TVQ2zd0Jjes+fUyTBK
 5I7n+Bz9n2/gblbrmrMSYOT4P1q6pTe4ww05dXscuKjzViYECP5HgO1ipFH5cDKmCLIQnEw9kW1
 OoJZAO1Fek5f3sluzkGE/YUNBwg2Ai76nwcE2WpkXHFghC4MfIpomIfKtIswXdJ7EVUUyF0c=
X-Gm-Gg: AZFdTZdBIVhjO25tDlDDBUOynHJ7R5RsaLxn2V0y1RVbWXK4ILeiYiZEst8Jbzq3ClH
 zZK0B2W+sqWe7ZiHo88j5JKD+rrMOHA1mo8lk7xbqXilW+doFxOhnPIUnsZIE+dUhlbfomO8oyP
 vGyWSKA29VkpiE8CN4YsTaB8LHL5ygCy7e2Wmspr1261izfQtqApbVoH7VseV6KRRIBXcmNji0p
 qs1iXrOSAH/p+AcVnrQZhVqGi0q3Hd3NSVJ1pV5Of1d5/ZHEZcwrf+nujiF1ejerVYxKlw4LhgD
 CipHx0KUCGJAT6hKKTJrEs4Qv07a7P5XZVIibzI5tzhfcyFAVeQ64nmr/NpeYjGXAzeZCjER1gY
 t/aTnBnSwLjY7B5cImpBRJsp0iNob/bCR62E9gQCCabluRF/RmsXKZLm75DL1X7RWgkGRAEg=
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id
 af79cd13be357-949ba82824dmr5432546485a.1.1796025650728; 
 Mon, 30 Nov 2026 00:00:50 -0800 (PST)
X-Received: by 2002:a05:620a:6f8a:20b0:945:ede4:d247 with SMTP id
 af79cd13be357-949ba82824dmr5432537785a.1.1796025650230; 
 Mon, 30 Nov 2026 00:00:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afca58asm1100500166b.65.2026.11.30.00.00.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:00:49 -0800 (PST)
Message-ID: <fb9072e2-f82b-4c7c-be45-726454f4e858@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:00:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/9] drm/msm/a6xx: don't leak the SQE vmap in
 a6xx_ucode_check_version()
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
 quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
 konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-4-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX2pR8IrkISGOs
 jtIlLVUECDoCTDXTu5pQJDFMxCrt7hvUcsuI3egVPl6fXTU2+2rwyjn29HmJOigtnmEebLXR2By
 can3azaTB2VTVYMgZLjzeSVoOTJIGlA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX3+Vr+c3zJf8J
 YEz//iB3TKylGjtroXiy0EQ3RIbTIiGL+HQPuawSQTduKMO5UxQxof1/9iczHB6P4kZLlxr5EaK
 Q5pGO6ykTY55YvtKigc76B1j/WjDb8f4FMx/9jHTnEzBJJoEu0UEeCMXwqmVQF9DwajtJ6QY8XU
 jCYWpx2F5QEGrPNIlEU8ZZBoz++XhNW2hb5K3vA08O0Qllny7XF7UmQhhKZwUUUskxWFic1vYte
 96eh8PZc6jaLdKDhssmCefWVJ49bDJVi2JO5xwfqxvZhd0NErv4E8L9iosxDlSEy+jPD4ZbR/gH
 50UJj0QlUNgb6o2VcZkyHq5EHZ4XuhkWuqDyLlBBctnRqldK3oqQsgBOiSISRJnGCdcufbifSsq
 M6yEs2J38OOJHerqBN3qxosT9ORJ6no1s9X0r2KnSYczJIUfQV+424QPRxVBPT7yUbgIOI0jyPw
 e81YvjA6bOHZv8jHx8A==
X-Proofpoint-ORIG-GUID: 9vXzyo-KmoIi6f_nYCQMG9taza4X_f0H
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d2d33 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bKV3sHEed1lmoEAmaOwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 9vXzyo-KmoIi6f_nYCQMG9taza4X_f0H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300031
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> a6xx_ucode_check_version() maps the SQE firmware BO with
> msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
> the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
> still vmapped, and freeing it warns:
> 
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
> 
> Go through the common exit path instead.
> 
> Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
