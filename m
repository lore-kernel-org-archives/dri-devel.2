Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF05606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jt3H24u4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1770B10E647;
	Sat, 19 Dec 2026 11:30:00 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C75D10E52C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:29:49 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6tuKB771838
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
 G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
 9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
 PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
 hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
 6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
 I/QgHQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes5rh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9247b059404so219036d6.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797679788; x=1798284588;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
 b=jt3H24u4Ex7stymf/QPzf2WQsZ95P7Ssh357Wfgqq0wLB5Ozs9a5vOQ5qIBK0gtV4X
 330BAOM+r1wtqW7aItHZSzKqTowfnJMwIVhuRV2661eC1TlcU+2FQOtT//Uji620EzfO
 e45HNXI4XtG8tGJWBOCvQR9voK2J9nKEhfUfCDTEbmGHcFI6Ox3mop1AuSBq5Nd0f+7v
 6QqSY58WExS6VJcWvfujkTksWPaj3HOfAx6udMO+ACEgTE8TfMGD8f5CwWa6bWgn77zy
 y4E4yS4zzEyChqvS9/OIBZHEGdvl0h8uvFBVVGhvJwGFcEuSbPIEXaPMe2t9jV4hsDfZ
 konA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797679788; x=1798284588;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
 b=0AcWv6cka7UmYwrH3mC12aI6yCptrZlMhakD0rNk6OW0ai7X2oGtLLP6GhrWdWMX2K
 kAs8ULQnt9q4teOx4HWW8QcOwAIdQ7/EQsG8pcGXOi5HU4Ae08Zi6ft9XhETaMYo16ju
 zU8BWmLK2ZC6/vLpDZQPYIXr9s2fJtYoXWl2+7011LAI40TGzT9SYtrlCU1pTnnAzK40
 D9H88qPqWznjPm2c6iZcyt77YYs7pqim1GKPSvZTLFeoZnCYfkmV4LuzohoeKkdEJQfs
 H8AnOF3RnIi3udEtx65MU03GC19ItNTXi5rRHGgLlOoiZpJ80Nu6Pgkga5vOgtyMBlKc
 TrQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFbiqgvgobRI48oK8fS5qKqZwMz85x5mACfPy62aAZtU0hX/A6R6LLBAepXhd3g9VIvMhyUqb3anz4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGfcK3AcULfXeEOo4Nu4l5tmqDhtunrrLG5X9988417Y40GMsqa
 HpKGK9qI7xCqXKgPtT43XD80L5CLxa73Q56bDs4wa5cravxgWobSzS0TS0pDdMszZx+nU91nuwU
 pZAHqtPCXcoGSVMiEzEuqAhouxo1ReG3d2oZC8cqeGYlvgg+Blx/EQbBxvueAsyOt1H33L7Q=
X-Gm-Gg: AZFdTZfsttFtKAS66T3c0BYSasgtyRyAx3Pke1kYhiAwnhDOgT5IieyXBEcOt8lrI5D
 w2k3EA4aOCqKRn3IiiDNthc6pydYswcfDe98wxg5zaHtlz288B1R+iun7/z8PH6mDT0KgJcFBdx
 DE7OMMLknHFGBbdPM2lqZDqhJt7Fe5kWfd7CegNEItx5R9yGJKr615gkcrrzX4A49GngweLzhVT
 CUYn0xbOFgznSyh7ldgWcWXW080TNi4ELzLsNXvm2oPGqytM6MrXje6yvo/rhYuVERN21XbReT5
 U4je3wV2t9o3PbmrhjBavf7r1YV8LNlWTvRB5jiMnihWUhl1M7pn3laNsj0G1wWrrWa1uOF08ni
 fLN446JqhrS2Psmejthcidw57BJELP5vGb+wZeVdX6TbIkIDZDhG5KWLi9WGk2PI6Znq2cdQVDC
 cmrJ4cbQ==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id
 d75a77b69052e-5606a47afc0mr25097001cf.1.1797679787551; 
 Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id
 d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968; 
 Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
To: dmitry.baryshkov@oss.qualcomm.com,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hFJkdvk2Qx_Gp_Y4H8CmTXy1gDmiElw5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/CabMznQCUfn
 Z5KYtoEkm8hzKsZmGFsTTT5t4l+CVGG7h587U9CTnVW8XQ/rZjGSIIMYxEhq8W53/YKdLAYKE/S
 I0whjDssL8/HYUUNRncfD2KgnpKPVTLoxtLpzHMp0uN/QTNvM1ZknIavHNOpuKqwxvEaPXY+sF7
 zvJ6X6mQ/VFLU+814J90k7Szl71MZWlraT0RFYO2erFdX/hMu/lSoM0zr2MtX48r98jn7fp+zN0
 fQgpqZLHxZNGxeCMu2FMv4jIOHQc3H+LaUFqlSziRoKIG33/v2C2PKB9izn9I1zTUxi8+bMkxVs
 GYBWpz09FVvyaemljABWZOn1LUUSOw2RO7VHKWMSRREqjoeRvtnKUcz3M0NgioCZdQ3XmToy4IU
 yHCxmCVBkGTI/Srd/JhwbIB9QVSMJdK+/gLwIOApfZvgkTgjH7fE8qG+k6Vsb2oX0sOVvUimrnh
 5Cibpn4b6ksUZr0qeig==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: hFJkdvk2Qx_Gp_Y4H8CmTXy1gDmiElw5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/qbPMhtbQcIy
 Ib5a0X/ZA8nd4f2JMDD7en4DcmEZHYquN7W/QOm9Fwbk/ORHIYh5yv/qUWWroVyYIHGmwTtVtb7
 jBZ09qZ8oz0v+ZbZO2vLTyMg7C7gf0U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045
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

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
