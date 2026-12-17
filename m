Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F557606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xnn+ASKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SM6g9crs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC58610E129;
	Thu, 17 Dec 2026 09:16:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F5D110E129
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:16:05 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7c6FC4071363
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=; b=Xnn+ASKV+fF7AccL
 t7ybd5yAiJlpGnGqirMldRNh+JUElBSjhbMz2vQq8Wuz7pfy/cRkeIVplU2SKDd9
 fPw61Rklm7/I4qgfJAk3ceEhVDTw9X+aP9Rt3dNFMzYZf8I5546fyY0LwfDJpCtX
 Fv2nhT5P9R55ulE6dosRM9+UbwXZoOgrpJfikGGNsueRfRrriXtpb1bD48lARFu9
 FdohJFuIzeBnZ6wxCvIJE+wfcDhtu4ItngO7i+KgoLZOymskSW443lRiiYq9YBb6
 ++lVF9gsEsTKIjJ1i7fmOLK7aSEkAAds15Bv7vIek7EHzgu2A9cI2X+9iHW+F8X3
 pR2qsg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h48bj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:16:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94e8dbc494bso14568285a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797498964; x=1798103764;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
 b=SM6g9crsXsem4PD6v5c0FpgJJgU1fbHoJl85frq6YUBgnT8dScSPpEA9+VprZ1q/rX
 Oi6baSdWt6f8HOal0CirYsar9wcsdKycw8Az148so3lF9tUVHh41SQko2MK5QWhYg4A3
 GWsizEP16UyYcVbwEhH/Te/2giMKB9GfdpeuQb0TF0HuchWuolKL+grULxI/8uUai9rg
 FKZSC8wTvVNnz+ElzUAWFxs+1VUfFrAkbuxanQ1y1PXACHnRUO6mtZzBaklWfnYxLSVq
 xqw61vXDBNB4sOxlq/SKVnFhWQYYUFFL3fq6TlTNoG30vEQ+q3Vo01EYeCTcgx2AHR2G
 QOFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797498964; x=1798103764;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZWqx5DlxCQ0LV6FdV06qp/LDb+kC1lowW3BZVfrSpsc=;
 b=Pr67IiLLq8T/qFUJOFZ54uBL3zmm7p7MFY7dwD0D8c2u/WrficD9FRHyeAiL4xzia3
 4KPJprUYKlEeq0g2/S00ZSk4Jmxj7+c9ZCWqFSe372kHLrsSql3IJh0XIgG9mEMnEPjx
 Tb/c1NP7j8+W4UFShGYbxvhofSOHfZc77m59iJhC8KT//yFoqCaHhYJ3QFw79/I4YlSE
 3N7kcjENLieWxq8eDleHQ4ttFs7gLayXoE+e7aq2h5HIArJDPylPWHz9mUXkc7jra/Fm
 ZsnNRUK98ZUOjUivnjm38T9BWG6YdqzSQSSssTTBj89NNzwDYgT31l1FbQX7O17z5Sq9
 KKAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFRpGJVwoymsHgHdZ84U6/2QKdV/RMbjL/MvBMgWKfT9lXI+4cTuqNUU/HOWXYH871nTU0rTm2Din4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTq1FIxvVkWJ7l9nJgndEnqz3OM0lXUVMpQxfZHQN/62u5PYSF
 xHYOFO2d9R1N6G035qosMmAhmFBq4nm9m4o6AXPQEh628rySRnYpU87dFtOXC0Km6x4ewRCeU9t
 jrgeMAdsgeDyJwZl/zYnNga1gAUtXg3HJ5sOOmtS53LaGTPIPUPJvJbdHz4YbQG5eeblCb2c=
X-Gm-Gg: AZFdTZctVdSjcoWd+EmXeAg2HAA5vBRkhCTuw7f9SP3T1hOMYHXyigjmaD9MaFwkDXL
 YwGhrB6fkR3heZ9SeqrpU3ZYuba9MezAacUSz4VK8I4lz9QKP0M6yog+EnolV/yYo30bJdJ23Jg
 rw+ev6Av71z4aY6QxCPJ9YHRPuruL9XbAkmF5aRiyfT45kXtFIh25rsWlTbgmDRYK5era/v5WVv
 spDQZI46lyZjDzQQ11zZNR9qNWjyUzBObEjh0okyZAfV0RwvPboZkxJV1IQJvUi4ZSI0G9+nyi3
 FrGNdLJkDZaKl2ILx9NHiJB6qwuF45/mV/bIFW0IgQ2IFk2BQyYdpb8iXGEuVLXlXHn0IJpRuHI
 /uwRuT9CjcRPfHBTqwhfXUq7OEBlPouUc6sJP6TFTN7azNlZDAjqzJHKBUBhwwK0iRBXYlTpo+9
 8YM+/+sw==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id
 af79cd13be357-94f0b74d002mr204676685a.0.1797498963807; 
 Thu, 17 Dec 2026 01:16:03 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id
 af79cd13be357-94f0b74d002mr204672685a.0.1797498963336; 
 Thu, 17 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1bd9sm158138866b.42.2026.12.17.01.15.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <315cf618-b544-4cfa-96e1-9426141514be@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:15:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/5] drm/msm/a6xx: Read the PDC resource addresses from
 cmd-db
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
 <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-2-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfXwTqze80cBgXR
 dZynhJR+NVGyrcLyCwrTvqvaz+5NxyA5ly+eCSsmTxbJGAvoyMZJ8Aw3sOqitkmycHLiel/U0O6
 3zOK1d6Ip0fIQwjFlMDbAsspVrW/62qY/3UrLzQjWOzfZ2n4XvNdZX8bSCPofble7vHbsEAo5+o
 ab7Vy4NKobkUB0JhAnB9zFs5q1PPKKVQPSODODxgBnDO1qBwe1g6r2cLZT0m0Ic6WJxzKAW+fab
 bIfbB/tPIq3flw1hVuyV+SjbFhcTtlEjfDBclhi1HgFmW/cQF7D6ZDAslhrQS9vrPthwoNnn4uZ
 RHkuGEDcdVCVp1cCt3AjUN13y/vnDzgRyCje4USofrvlBO8547jYS+QrsEUWMspQUlIJ4T6CcU7
 jStAW8hP7AfY3T8AoNmKJxrF3J54JiF/kX95+h3y6HZKfDu+7UQMVSs7D+9qo7xMWcxgamCN0wq
 9N7IU9o1O2NfqqKUDIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX1lQCGYWBK7Ef
 HOrKS8i1raltPtDoAuYwwwc8n2Rf2Ng+nUPkjp3kEdV1VSmbnrHLv0xCyE3k92oxf5RDqqx7GiF
 GFaHeZZ2f6AIQcKovT+u1uVzIyBMv3g=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23a854 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VU_ZnAhXrbLeQt2rDNYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: fs5SsNXneX0NySRhxoG7VZE4Ju06U7zF
X-Proofpoint-GUID: fs5SsNXneX0NySRhxoG7VZE4Ju06U7zF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036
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
> The GMU PDC sequence is programmed with the RPMh addresses of the xo, mx
> and cx resources, which are hardcoded per platform. Read them from
> cmd-db by name instead, as the downstream kgsl driver does. The PDC is
> not programmed (an error is printed) if cmd-db lacks any of them, and
> the GMU bind is deferred until cmd-db is ready.
> 
> No functional change is intended: cmd-db holds the same addresses as
> the hardcoded values.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # SC8280XP CRD
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
