Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FBE606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=REx1Am0k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TlAood3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD53B10E284;
	Mon, 30 Nov 2026 08:04:22 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8DA110E284
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:04:11 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5HMkt3367656
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=; b=REx1Am0ks2xVB2+H
 lsQDurnWw3iIOfWxZKz7WWQMJbvzpGbx8Rk3wz9b/jVGLoYob4VMcU3MgxgcDcWo
 unubkfAiwy1w5V7b3N7u5fgt4NYssv0HlVQBjSbUM4FKIkcFjcZx6kiszJGhu2qS
 kNEXH5h51hTy4J8eyMNFKYW0koOFzbyQeFJkrGoNGF+Fhz+OF4Osf3ji1DeCS4p/
 BlDIwTXgfae/fUY3A5lXG3kSS2LGJN4Zez50UUf6HIugGQkmfiBaLKI3RdEOUnLz
 cefGSa2KS4EDvnwzSvp6oJcNZ5RgTZ8OkdOlSv9b98RAaxDSFPgBPAwl+IkwY9+f
 TlkX8w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhqq6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:04:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-997cb8c122fso161070241.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796025850; x=1796630650;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=;
 b=TlAood3fJPU4025QcSz76eisWVZJH0k5uyJkGi+Tchg5VfJ2001BUfbg5c2h3hA7/+
 dPl/3hu5e/4kYcKAM/ny5GvTaBz/u0GJ0ijsexuqwYjTDQhDAt0MBj1X8robnpBc4zeE
 l3EvGxULieFS6gKTGYn9FFBgGJYYa3LkfKqqo5yoKXGACIB69uevR4O1d50LI6wfNs3O
 xF58WtggudfMbRheHzqn8/nD1pCqS7qAiKYS0i4cZFz9EOlWMhBu9SACj8hrZlxRhv2U
 7C1TWc80mfazah7Yyt22dHGnNOX6FNYfZCysVb1NTe/lxDPF6Mmqje7r2fO+scGcFmOa
 yeJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025850; x=1796630650;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i2L364dGZHOF9Pv/k/p/muduBmHusgqIq+XusBzSXog=;
 b=WhuK1eN43lCSi9tDdPcw41OjyFau8pUqUQrU8a56QAjIDxXQxksCsXSEa2iHM1IbXH
 qhSeEaAk/O0v2OcPP7Rii3W3F68gGIJhK/+K/gTXVH34B4a8BH/R+VlQz87eL3iqckSE
 Z3QdLG6ltrewPE1JcMenaROYH9JFVV9fwrztK5Hok/giO/CMS2qaLnS5PgJexXOLp2gc
 8y8HIuq5AbB1/tQhR1v3V66hHFz0deuxWQJU63cDlp9nXWmmJnCIWTyGaDQBLYJunl2f
 XImWwmS/uWYis7eLSFCgt4THSpMZfcIovareuK8nuudEoPvREzN7HR34IYcqCJdoAxLR
 lS9g==
X-Forwarded-Encrypted: i=1;
 AL+hErH+Zhqs2K1qHQonYDtCNtEQ0lMZUKWyF9GcWWPk8jhBxpQn4kbVAHDfS08uEdQyGq2fV87Q2LiqLLo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z957ZLUnVbAxsSuXO+V51+9j18c0Qlrc0ZyD8B6Nk5qPcL9ztp6
 TyGZX0fUlB6tTdEMiusbK2CtnT5FT5a3J271jEgUUVB/gbBSzmkChx9ZUlzwCkDeOImQEgaRqQX
 uv+esJ3Dbqv6p7RtvU7k6OJxXHXFLF6cIc0eDrU6yW22yMMXiMk/lZabS1zKVxP6X1jdIq0w=
X-Gm-Gg: AZFdTZeBCvvSGII0xjx8S/Fjf2YKv/sNZ0sVXxouyTs/cypsD2AbH2aw+iA8QtYXZRl
 KqrjrtKp4JHJi4J6+UwoF2aWsI+RzEcu5AosA0MW2vKm2YYO6D8UvyS8286rtfYmaRZ5eJZYnT1
 HRJBT2ujCGM0U4AAZWJ9+oOgCeyrtFLn9307/YP2K1dwWVG9kxa9w0DleVzUYbBb4opMUEch4FL
 wIgNo+N1HUH1c7TI3N2J73wc7cNukeV7IZrbQSdPHovs7cz/EQ9OucZqe/Rgnm6jjDPlmMgjXo1
 W1Vnr0z3J6YpTr7LWoFO45qK1GjJVaPJJAVRah/VoX82WJXBSO/urewr0PRZXhqlpN+9V85Hl76
 CG5n715TTUs1C6Ol5T0PCFD1MIUN1din8vTbDlK1LEh6ZjzV1ulLbMWpEXvUToJY7Ph8VPLU=
X-Received: by 2002:a05:6122:8b13:b0:5ef:e8cd:125e with SMTP id
 71dfb90a1353d-5efe8cd1342mr2007481e0c.4.1796025849981; 
 Mon, 30 Nov 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a05:6122:8b13:b0:5ef:e8cd:125e with SMTP id
 71dfb90a1353d-5efe8cd1342mr2007420e0c.4.1796025849496; 
 Mon, 30 Nov 2026 00:04:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ad01b0bsm1119971466b.10.2026.11.30.00.04.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:04:08 -0800 (PST)
Message-ID: <137f4e88-cff5-4b78-bb0b-6bf54bc25b08@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:04:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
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
 <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXzvjbK5nruQZP
 5JCxDoMNFoOISJm3pH8n5B27d8C5Pmb44vQ/MtNgCtV9gcsOnaq6g3LYhFG049pdxoalNgYsj6i
 /MHWXCx3tzGMCf0uonLQTACIvgKL5x0iwkh2C9FHcInLP1bTds/d8SwTZ0KHVLxljLTkYtDbh5z
 Apk9uu0uwG+ITWRTY612PN0Cg9mZlkbwZb25IASAYI6QEAmw9hI/aVkzBWb1FIovVBZdU6ZcVue
 BAQXAMxgMvZkokf+v3WlW2FHHC9fIrHMB7zbSv2uzFq+aCh9LgK5L3c6XTzyxSV/0IwH7T4glbl
 CYkC6he+6RSzubuvAj6q1WA0wxp8/GUicuxb1D2FufOfwcmmcwLcRTutpio2GU24OtOfksl+bjk
 HVPXyZRMkYkCnju2qlvst3oU22nvKHBd4XdUnTV2w4YlUZ14leaFclI3OXoSZn7DXEfXOUPBDpQ
 JXEYym7a1Dl7Sejmm1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXweJpWaz9+qug
 b4sr1fDKMl32V/mH/lvn8ixUioG7sHYU1WbN4vYlmrfvgUksdcLyc6JTRMi8Lett5cGlEpg1CfF
 jtcv4FOgDg7bzGV0hApzVEASMM0+ioE=
X-Proofpoint-ORIG-GUID: vtD6XhsLjgMQlWEU8CjRllcqlT59wX_o
X-Proofpoint-GUID: vtD6XhsLjgMQlWEU8CjRllcqlT59wX_o
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d2dfa cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=P67A89TnnuBqDK853loA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031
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
> The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
> it vmapped, but a6xx_destroy() only unpins its iova before dropping the
> last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
> after the firmware is copied in, it is freed still vmapped:
> 
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
>   WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
> 
> Release it with msm_gem_kernel_put(), the counterpart of
> msm_gem_kernel_new().
> 
> Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
