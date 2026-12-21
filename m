Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CA5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Um7tNtV9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THF/uYzq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA5F010E8E6;
	Mon, 21 Dec 2026 11:13:15 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB82B10E3B4
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:04 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLB4WVD3404655
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=; b=Um7tNtV9YCxIHUHD
 cjGtgtbXfwIZ08K3UQmI3yUIRNF8swzAAedztOCRF5xlr8Gl9pieJYWYlY8HZQSq
 6SyNVePTEdWg9a7Ni+ul4emFy/J2Ve0TzsZzBJseW4QdS/tTmot7N8+R2HMvXoYU
 z50y9nZqNJnEKJNpeYPxOJ9KY5KNYJQ7K/7aYYKhIGjY7gS2OO2Wx0bziUlZcxBk
 ZZKi8OHFL4nUbZ1+NsRQ4+GCcua380AWX3eWmKecCYjZ/Z67CsdNCIufgaeZo1Qf
 Qp+/zb4j7YZwYExQ7PRM0caMDb4khLVmyN7x/9HAR5YFRJqnUdwS4UfG4NofeufV
 nLEydg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg0v7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-924546174e3so2049886d6.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797851583; x=1798456383;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
 b=THF/uYzqbFkfzlmVVKmzFHADi2mVE3konncVu8Cu4bUPsIm4a66xOtCv5cB0ad70ME
 rxHDUK8TjNyauEINDdYyxNL7nORP/mv4p9CJG5aXZiR6yZg1+DuZ4RB4Uwjpu6uFsOvX
 /i5laNJ2cri8kfV63jFc8wZVcL0YpE072q/KHKb5q3J8/rcOpb0uO+pQRf0qL4vKL1lJ
 r59KEcnICKoesJGZAVYknnscAANRSzvZ/rWEEKsppepdwk1NvhGqfHyvL4XgVtbWcCOh
 vvVw2hCtSka+NXn0rQuQrCTF35Y7gEJ1ePsZvHq5ENPSZ5VfgOW9ncgIX2XOa5KjgGtL
 G+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851583; x=1798456383;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
 b=gsAC+0gJX6eHuui67Ftpz7tvJi+9pmvB1mwaZMbkesAd4gQtEr8yIx7n895p3w7oRS
 R37DBQBi/9YK82nuHGE1ZldPgIJv6P3r1ifN7nRzAQYay6qNSCKm+PnPoCKC2Pkt0mp4
 c8ILKDvqZ32K8VL8d8igEl4VDtl9Dfsn3PeQTHPaxSpKwH10tIAVls5vU0b4MvajCtmZ
 uaSAI5Taf/X3INZ5xZwPDfdNmn14WdsvHP3MctfhM646MX9oFUikdLOpClPJO1WNfE4P
 /2VjR6nJzLFOcYm6ukRwGrI2vsxvuZmD3sNEJSjc8ZZ5COt0gtKP1uR5zmPBxtgsughU
 hrPw==
X-Forwarded-Encrypted: i=1;
 AL+hErF8r5ktnZta9TNfmXWKTVGDqsIVlaZfX7s618JeSkipEAtSIcX5jm4L+weRAFW1dXz1cSBmvUt9LXY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXPY3oArNHvZU3D/oMP8HQ0liWVFMY29VVL1sPlS03AquQzo7C
 4yuRVDB6m/EVaSjSlSbMSRIES8S4wobesKzUGrYTAiILvGnuoND5uSIUZdDbql8aRNPhn/0Fwn8
 Hev50fbOHQkJy4p9+C0PahX4KkkPPEPqPQHBTWmGjvsjwndvyG533MEKnfQfuphWS3DAmIgI=
X-Gm-Gg: AZFdTZc0XPtuREi+v9p6XvGyzbFTdSrgDBNteislt51Hb4KA3OfUIwRbd9RCYq7Gqyw
 98xO6xHPy1mM+S72Ji6XjALaBchreiN04qMg2Nqre2DE0zFD9pJiW/i9hj0d3a6ZC93NWfjsuTy
 3TvX4qoCzDaQ20tBZy35ovs9qAVlET6A7MF83CclPIPbcbXd6sPeNGV+zuWhZB8xavyy84/H2jb
 ACea22cx/ANRNSOYwEcxo7dW5IxSPE/NpXgO6sMSZtIBTg/XCpM6cgh9MWixled5/+q8jR/+V0U
 FDLHKasoRZYZ1lSbh+HaJSZ9VurBPiUdpDX0Yg+gUb1tmxTGry6nZo+gREseCn+PrgmsuJSeSkm
 ZvjkbvsdbFClmQ6CI7VkaE66pIKXhWSmc+LMz9wKIl0AfSx7Xbte38v1XLQ7wLeUC++50UixS5m
 2cEQAqWg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id
 d75a77b69052e-5607707e8c9mr96366831cf.1.1797851582826; 
 Mon, 21 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id
 d75a77b69052e-5607707e8c9mr96366501cf.1.1797851582420; 
 Mon, 21 Dec 2026 03:13:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43f72dsm164948066b.6.2026.12.21.03.12.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 03:13:01 -0800 (PST)
Message-ID: <5c3ba75a-f1c7-41d4-9085-7b36be714d81@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:12:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfXxjx/KoIiJUh+
 B354vSJUI+T8uYIJ6PraQekcy1NE8IyOveWMk3hR3uOiQhS2r1og/PIyFQ39gPBUDbbZyJJIRR3
 rhI3DoSGUsEqNETtZYn+Y7c6A+gRTsI=
X-Proofpoint-GUID: WPO-FSPPy9CAfCjdlWo4BQPN9RTgd3J0
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2909bf cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0BiEyQwpd4GhQSvdZ9gA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfXywfGhnxyXOYQ
 vbWSX3fCQfZoaOgL6S4lIqkjchwT13I6jLYX0kVhwdrQghha8HvdUkru+K43LymOv2PmPG/0Mqu
 fOOjbFHvCl4F9dMMI3VjCWxwVC/oIitlix18jZpPlwXqdfyvdUQKOq4bsB1VtxTSqEBafELJCku
 tRit5P3cpEJKkMrS13q2D2fGtAKyU1kv6fytsXnoOjMlP08kEESxf3in+t7ALJt3XShH5YJXweQ
 bvJc7t5V9mDew2bOia8AxVw2G4yC8uadMw+4Rf6b7oaTz1ahk8bMM4mavZ2eiyGQVO2FRedDMab
 mUBRPol6RmmSUx17xjG5suUjJ1piT8xeyIbj723A8gcuXKjQ0QkKoYWQcgXGiEMZLpd1NVmb8Zh
 1Bg4bar2vhRtvMX8OD6/AgQRg+ihpMqfdKWdEZ0JfESri0z701/tl0d9Ffed4P5zx1LdenAElV9
 II+FlmUKRVslz9PQ4Ow==
X-Proofpoint-ORIG-GUID: WPO-FSPPy9CAfCjdlWo4BQPN9RTgd3J0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210028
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

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. The panel is freed while dp->next_bridge still points at
> it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action. That action runs
> after .remove, while the panel removal may still do AUX transfers and
> runtime resumes the DP device. So keep what those paths use until
> devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
> and its mutex, and stop clearing drvdata in .remove, which the runtime
> PM callbacks need. The driver core clears drvdata after devres anyway.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is still not fully happy with this one

Konrad
