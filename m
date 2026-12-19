Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8C8606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQIo9wZd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Em/k454+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D122F10F238;
	Sat, 19 Dec 2026 11:26:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A564C10F1BB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:26:13 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uprg1582486
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:26:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=; b=TQIo9wZd0BHZNVI/
 TAclIx8HxVrojlTcsjz0B+gRynaK5CtXHDPcdvCXE7dUUtj72cF4bPS47snxrQdb
 KC6Yc/J4EcXbGWrbUhNMeHF30qrdZiXCIGuG+8uQWzEal60Fnvg1p02a3XGlUXl+
 S2eQcQIV65gCaaf+AuZt+NNNv0Ux8wV4c9SzELA8OKnCCyalTiVl+p5K4Gf2ZtUF
 u7kAeEVhrm8f5jGnf2yvnaEDJAk+obs9Bd8iomsxDIBLo1w9IsjRA0CWunGZToh2
 CRHrBLnN054jBqPmka1L5MeBOzKQ457Onxl1TsUS+z1cQxkveuVDnezd7Lx47IGI
 dmLaBw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgygvh2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:26:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5602cdecf95so5732101cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679572; x=1798284372;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
 b=Em/k454+iZqaeB1aodaei1aQE5AWHQxiOR9ujk5jp1iCpDhDTQKKv89r8kio61CRAf
 C5z+MA8mqkKpmURNhpNs0jhwn7lcu5BwXEdUHIdIeBSsvfyHnFgFwDZz5yXt9KjKCPwJ
 GQPCv7+hRakSyOZRv/QiF1R9ksFfohzP/BdcEYaAlq/MN2qVJktQ6ujwflWltuB8W8rK
 ChtlY1FIa8Qvh4S5iCMSqneVJGbvg6NmxB6dYLBYyjCd5bqKBnvTOUwbydWkhl6qKF7K
 Iy/A5s6nVyHtASb2Mmn1PjDsy9YnnpfFJ0m23oL5tEPcXmL6eaqwc1RLbNUySKCbe8Tx
 lngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679572; x=1798284372;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
 b=jznzjifGcCR1WQ4GeYrM5qMyGFZBPN8Xh4gmcwVn21Xvgk1pwHdn9P+DGsEqj2WwUh
 g9CbvvfM05pXmMMXBaQABknBffP0HM5b5ztuvcTQte+ZGsfPKbA3xGrFkFNwe0Jfd6j5
 MgnfPzN3XlODL5yCA8MtWPTqpq8pJobdbMcVnKEUcA0D3RHc0LTPLd1ccdCiZyqvDL08
 MNbmVXwLU+LBx+UMps6FO1fAUMF0KDmu/+Kf4E8Xd7biFXhF3h/tA0W0OjIaV3DNZQsc
 NTUr19JwKlZI04HkvipgeXUOltz2JNn8u+bXOlPAA+rknFYBl64dy6f7CNxv2WLFIwjs
 ce7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGUb2DvtCC9meOVCiOppVA0Vf5En3l9QTgEEmtqwblerM48zIQGn15w/Hy+YFaneUXvtT1Ml2Pv11k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHRWxBMh/jXw2Bkyhps1Cdg220XRsC0wNn7x2WSmignuDsrI3J
 cg6qsUBl3uv3fFSoVsmVS8Nt+WhSOztqRT+Jjz34aM9OahO6pn08EmFq3/yuCHH4U/a3lTw9H28
 DstIX7swf1/y4RkPk/o+EKDzU0OKqqUjgDJDmbx5qZaZplXkKaqq/FY/MgAFwio2wbOXlLg0=
X-Gm-Gg: AZFdTZfsBGIeCteh+s9HMWLR7EAPWrvOUzxZZG3G2CPf05Oa4PIV7uQpYQT+DgweH6B
 al5NQGMt5snrB9cbMsnFmPLyf6/aP6zcsWeBmSFKe0toLauuTY2PP8mZXGTxBmvvnw+YK0PLTLj
 ONMGum5xAsQcG2b6fn1Qm/tdn9y4WjDXc5zAwTkdk5GI96z8N/u0NFgwW4RL1A8S+lSMz3Il9EX
 FA8uNtqIGFVEIcM7AJvDxpy3p1WH+7dxvLuO1Y6dWotPxS78igeSIg18nsKdU6Orz9vBNPBZVRs
 SSrVom6oOFpqdp6HNr7Gkgu78uN5Bh1Q4LemeczZNOeUUx/Kz0VjiqFuxVKaUG7+MuUHN8jxh9M
 o2P6CzMEAdfJyejyF8GxmYlsxw8kFkZ924q0oM/svxt8yEwz3YxoDPLy1cAjNBkkraYb6ZzY2Ob
 MCL6zOrg==
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id
 d75a77b69052e-5606fd1fa1fmr7306501cf.0.1797679572018; 
 Sat, 19 Dec 2026 03:26:12 -0800 (PST)
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id
 d75a77b69052e-5606fd1fa1fmr7306261cf.0.1797679571600; 
 Sat, 19 Dec 2026 03:26:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a660d0asm33680366b.83.2026.12.19.03.26.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 03:26:09 -0800 (PST)
Message-ID: <4899914c-b057-48f2-bfd1-d8b805bcf431@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:26:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] drm/msm/a3xx: report CP protected mode faults
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
 <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX40+ryraI6OiL
 HypHwvra5oPffIucl135/8rkNg/m9jbkDWWEQIS1XRQwY19EHT7gIC/ulzGQYZQQToolJEh3vdA
 EPUx+Er7kFEvtKTOplDRk6+nwolWanU=
X-Proofpoint-GUID: M5aO2pHA3q966Py94k99qtia8nYzUELc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX2emIO62z0VQ2
 EPBN7g8M12Lp3hws0aNp+2Va6Y/x7blE6s9zomvGX55G7EORglk/lI5PaLcvMbiYiyYA8MUbqng
 07LJ4WLMt3RrOk3gnSMu5BX8WxRIPIG9IXtMBZ1/W9uUZZ3KBmq7cl3dVRWWjamNiDtEFCLW/Du
 lRueXOFQiZhM+x7vx7i+3saRR05CzVqWe+QpScVAwNO9kAlML9m1hFDW9DPcFPJaDDNhkwmeWi1
 cAk23X4uSB+1XfXEtS8ZGPdG+YZrYtDKXs1GZLL0Tn1TTvWITIRuVnK1Y05JSt7WGDpNfBTuNEd
 peJ62Yx8pm1TIB/Foo3rtOQkD/DOK6IWB/ubF4r1FdOqTcb4ZkukZ1dznOlJpVLDP6CJ+UVq3Bd
 1Jcfz1vNe/MOdmjbLSKTGtUgpnfbvX16rsGdHdoNrzIDSpmMR09Ve9Uu0uEC00Ts+n/8P2wE9n4
 jCGHp35W+lWoDKHg0Fg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b2669d4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=u5LhaJVx1o9W8WnieZoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: M5aO2pHA3q966Py94k99qtia8nYzUELc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190045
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 9:15 PM, Dmitry Baryshkov wrote:
> a3xx_irq() acks every interrupt without looking at it, so a write to a
> protected register shows up only as a hangcheck timeout with no hint of
> which register was hit. Print the faulting address the way a4xx and a5xx
> already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
