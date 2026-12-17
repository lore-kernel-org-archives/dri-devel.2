Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD9F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5ZdVxI+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19BE1112E5F;
	Thu, 17 Dec 2026 09:28:40 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2D8910EAF4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:28 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7c2IJ1996282
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=; b=CvYXtAlKEtaOuigV
 hRC9b7p1o+VBLQL33QKkXnc4953SqAbj8ItAICz0DwDEK1ZENVyg7KKPQPEj5UP1
 l9hRZTqXSp4Qg9+sBPhJTOxTlShIXa4oQP7evJLO3P1wdRTIU61VSDBsHOciXinU
 5X+OtWMSpDuoDzmAjLLUpuqHdffj62HA3Xw/to3gO2nxJ6sKlU78ca0jI7vKzGtv
 IKh1BL2Bt03ii2CmWPywZobdGIr+Yo+m/6kLCwU19UvVI+8y8ip8/hhqO3oOwM4B
 vgS2ansyMT6rC43X0mahH29sjNNMmodCFCc6DlP468widOF069Yy3PiLAI/C03zz
 Mz5tkQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbkhqw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ea8072fc6so708521cf.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797499707; x=1798104507;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
 b=M5ZdVxI+kofiWnr5oDuXCwvXwnL1Qa//wJxZujHBteaOJdsSBtxvj3r2pj6Lx6txjC
 AaQqLcsgaen4KMP3Scb/wKpaiAv00TreH3+asDclsjKTKh56O3C9THJqBGGaxGiH6eHk
 umrRrVFNyO51NgZvGSNxaPFtwrrkCdfkowJFJh39iDzHpQWfaAy1V7nrwIo9BCkTtYk7
 O/Z3wvtERP9qASm01bs0xa5+mj0tu/dGBIgVROKA6AaIn05jfCF91AwGauadqNqzHn4z
 694Fy2poSTpVHLnFwAEglo6LECIlTO3+YZ4/fCx2a1HZ+85TQ6hFRwwTMqyJUPjeu7oo
 ezBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499707; x=1798104507;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
 b=flrl1wXAlAaFFAQJDU5LWXHqUNbAN9DBrBM1M3eQl0U8RGHmQhD0IfbIkY/vMqHVVu
 4f7l/GTwWoJ6tpkcstei/uwkgP0ief5fED8wmIp7wOcGeRImnWjEBCMciKzb6RqGHDT1
 iDobmgarNWzH1+pJrj5xYjiwIFdiSqC5vrVOQHzuGJWZHfQKSgTq3QwxT/G2f0vHc1Ks
 NzlW2yoB5vljTTnhz9haYOcxt/1RX1cal42i47NpHeyxQgxv370lzCoeC8bCX/BC8Nm/
 aXX1B8jQK25GBrx+4yjSI6ILH+hvd1G1hDFodTm2A1k3KR5ITT7dHw0wkKWdx16IV0Uh
 4FGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGdAZsNTSV8kAH3Z+f7xvIa9bznIYkf4GJ/IQraToZ/DS0zb7KbnkYjDWoXOXSJ1TjCA7IAEdZiDYY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGa2yvjrwUlEoHg9tCcbF1KdPqBzTpPVsMou/ZQ9wcSuiXnv4YG
 hfacNgxIXyDlOGOLOG3xTJtkFuWJiah4zGK0s7RVPYO6JIFc4XixKYiJV1rL8P/LbIYZ1UEVk7E
 eZ9P1J24yxtoZD0HgBSYixiMVAy6/DtCMmj5DdITGQ7Lue+pGzzNNcYQtKVhHBdXcfEmxv4k=
X-Gm-Gg: AZFdTZegPbsmu1AuRNLuvQb1gQP+WBXGOewkGMrCGVAtaTpy7lFbKf+h6EDSqMEOEJz
 f74G/Eedxbr4gqerQGMm7W0ST1B7MxxdYkY7RB4ir/BtuXK44/6WD/mwJEyRBIbrz9c+VlnYI8a
 ddQHQ2OHqTBCYRvYLMAHBG6fy6Rqk5lTb1jZxNQKzvrVR2VACD6ev6HIkV3hTGO1FTY6po2O0Wn
 m0Zh5kiGuKK8A5VrsRje2Gx7vs9a+VMlUDDxNYP/H31T0x9oqa0Al4wG8sPpnzK/S0pd6Yu1zuM
 wDjGMhvJQWFqGS0Y+eT4U+Bme0YcrVT93VIyA53FW0Ct09QjQrlwzMTOojxBeZBnKeW15bnJMNs
 MqkItwkcCV85SazVZ3HHwDv7RHSLxjejSndxFwE4JQxkQCgCcIcJZ2QqRSFZDpe9bbiy9wy3X+G
 FNiWCpzQ==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-560507f0b54mr24005731cf.0.1797499706743; 
 Thu, 17 Dec 2026 01:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id
 d75a77b69052e-560507f0b54mr24005351cf.0.1797499706184; 
 Thu, 17 Dec 2026 01:28:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56a5ba4d3csm26987366b.58.2026.12.17.01.28.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 01:28:25 -0800 (PST)
Message-ID: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bwKANQjg6jFmsbGmlu5HhsAjgV4csein
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/zDuoc55MSJK
 MMiCG4wM7Y+U6s5OkJN556YBU5GGROy0yWEmNM6FGZaF38trG6nqnVeykAwTwkUbptkubV9ucIW
 2AuXuBPF2r/l0WTi+hRoqmQXWAnt854=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23ab3b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=Zr94wooNp8FjXh98CXkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: bwKANQjg6jFmsbGmlu5HhsAjgV4csein
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX0M3EaDMj06CF
 LW/kOvNuOCIPYPWpiLtmC+Yd8oxd+tpqeI6v+c1T5ctDcA52LUYRYms1wUsWjCuvQlYFHeivkt8
 397AK6bDrsHnY0wjkmttoEMcJO1xVY2aGvtOfCKNp7HfHflCEfdQ2HBP1JTbuD/xZxYwsQZ99WS
 aS1lF9StwHdgldQgbXGWSVitAcnWu8aRZKQuKVmphwwviGcx9mMU/C+ryIV0qXmmnkAhd5FYD7s
 w+mCYnpkmnAtxTNifeNVmo150AHBHbjNJufEJVRNn+l6oR3qOCsfFdVZvVVHDvPVZKu4vDtPRqI
 KzhAcCMuUACS1Uy472Nv+dqvUAKjSt5D2x4ojB8ONOSeL1GV+jCLZSpNLesEwdaUpZPF4BtzOo9
 TFDYzzjIPOlg3/2IGpe6Sn2DKhITrqRz5DKXLLRcrssVTWEbXfzuFLTEA/RD2hM/DSArVa2WZlL
 y+aJo3XXTdn4dXNKLYg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037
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

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Unlike the rest of the A650 family, the A620 does not get its PDC set up
> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
> sequence, the RSC never acks the second power-up ("Unable to power on
> the GPU RSC") and the device hangs.
> 
> Program the sequence from the driver on A620. Like the downstream kgsl
> driver, also program the VRM command when cmd-db has a vrm.soc
> resource. Add adreno_is_a620() for the selection.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

The Sashiko comment claiming this write end up being inert on the
RPMH side is intriguing..

For a quick test, if you drop this commit, do you observe any
change in behavior?

Konrad
