Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AB7606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKf0kNea;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eh6LxvsB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B85CC10EC10;
	Thu, 24 Dec 2026 19:22:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE49B10EC10
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:22:16 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOIH2Aw857156
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:date:from:in-reply-to:message-id:references:subject:to; s=
 qcppdkim1; bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=; b=oK
 f0kNeak6USwV7oAs+93PdCNYv1o+RHWFBqfCdfyFSrlueu5/mqmz+RNQ/O1bY4nM
 arn086EGagwXiKReDTeNCFdjU0VuFWNHeA2ctNRwvX7F/8BiFnolcI/OsFSjHLOo
 M9JkT+5kcI7Cs99hdPa8thoycbJd6cv3FZRFeDH1U6DM/g8yFWB6DQHJWMw8q5LI
 ouqij8KELkysDx69LhpaA0NqBBFS6QQYl2MZkW0d4n2tpuYQzxZpMAepOuWIzTDo
 ysOMRdoPhkOR7i8OTfNIt0NsDyUar+XONXfdJhS+Sgw3l4IKdtwtWdAabAr1zVe2
 3Iiu6z53kd1LZctoUrfQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfg6t4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:22:16 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b74e885da7so46071217b3.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798140135; x=1798744935;
 darn=lists.freedesktop.org; 
 h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
 b=eh6LxvsBoA9Ma1gw1gTqseyriTJAegendTioTERy3iBPjYxJ1CHjIZyt6Mo+Cek1dK
 RKINH//DdnLTeuAw1ZlqTcT8hNdDy0VMIrIRO+EvWN20dq86cSH9DPjgYyvVqATCbyaT
 tWrjr0H+4ILr/vN0EnVN6yCmtGZyKRvYOFcVgIcFJ3yEHNJdrcP52zwR2RF0/+P9AjUo
 0NqZXU21Ab/kWk8FvFbnHInN/8LH8DxSdoYjuD5R9vvMVXDvnLQ4Cjyq5ANhY7zT1Mm+
 DOu+anSsC+EM+gQ4VellsfWpVdf+bRrG/YlwGks86hUuhDkmqHQSqwOLgQMt8HyeeAG1
 0jCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798140135; x=1798744935;
 h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
 b=2XgIW8lKA2LtQsmAiNgQy+NL+nb8sxqQ31Sl+ieRfvTnzQrv9i2fFAVjN4OiUtgzyi
 aagzv+xA6x2LvaZkugo/Mvq4ADzTLNnr9msYAb5/sPNqgsh8EqoCaUfEkWDnx1WKJXqI
 twShvhv4E8/pLvv7rcWtOgNDZJET1fDWiu10lzNUkos3nwWLm9c++rilE1jQgiYTxwop
 uo9xTnkFy1VIypborTKO6YJLhkJfEWrb0jfXU/MvBsSzJzbIXTXe/rK5VguDaZ0RtUBj
 FGAHhLgmTzqVZS83kWWnRgac+eqU59rgtdMBmyzwmxXeaqhxeCRBhOnr/AWntNS6lJlB
 cUxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHZ5HKtG0nXyXbDpgsH/7IG7Uk7EO/2DvlaiAgyjjdtKUxkJp6A7KVIQedrXPSseNfk0QWgGaREytI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFqlGRnUUQgQDzoMUDlPqzmrJmF88yoOtlwtRDLYLWYS1arH+MA
 QDPLV3tZu5/Hg6ST8x8OzitvRoSfx/fSYAGlXjGgENHvdApxvk7guLNCrO2p4jxJAchBEjjjCKk
 CJXNAK8ObeN/Cq9V/1cqPfuTDbPR2qGiMN46P4bed2ou7ccaocBpD5hqicmwO7XARCWYeIjU=
X-Gm-Gg: AZFdTZcJ4OSCxQgNwRNtZQa/Obhpb3UcMFRMKoz13fCJU9DkLKBkH17S+FbgrHDBlDS
 FFzx1pF6yKnGAU1+pCzyNAAJYBU0enkB9uplLNN5WB4Xj+juS3ToNOY/tPXPmTzBNNFZgHBpMMU
 PGrq0xRK+k8rjGg/soSfrXlq38vuE+ch6cIXpMknPjdjjqe3cAGO1b6jx/2DZseYNhszNsDy27M
 5t8EeNE1DfT0I/asmq8VHfqtAXAsXvjN5ZcvPK0rhRFEtP2a+mr2t56olOnhVr0mbAdHFkBFBR7
 XNxTZ9I+u52KMK5m68aA381rbBAeL6l90+faMi9jg4j28gQMil/VYgI18GMrcOY6NAyEJB7kxls
 /fv8BNI2bFTpqpnNq5uVq3v4H9c4tUg51R0Zi8X7gwbsYbz8TPSV8zR3xamdsqnYUBl/LQvM0cr
 dUumvTfToZnlUS2ZC4PYw5qxu9RWoYS5mYTCf/Z1ZpQinsNWMGgYW/ag4=
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id
 00721157ae682-8b91936a89amr31786777b3.53.1798140135146; 
 Thu, 24 Dec 2026 11:22:15 -0800 (PST)
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id
 00721157ae682-8b91936a89amr31786657b3.53.1798140134542; 
 Thu, 24 Dec 2026 11:22:14 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm72645947b3.39.2026.12.24.11.22.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:22:13 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management
 changes
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
Date: Thu, 24 Dec 2026 14:22:11 -0500
Message-ID: <179814013169.88784.17063309304028330715@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfX5bPt4DEXVlSc
 jRD8Xn+88ZL7jJXJ8w9uFH2ns0tasE1/PTT2OsLJPlKBP8yqiDeI6pNIts0+1vcbYvp2XhSkzt5
 6RrwFxeelnvbBf5ULRlCMX7SI3Ja1H4=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2d70e8 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=07e3Ecoj5Exw10aCqYUA:9 a=kA6IBgd4cpdPkAWqgNAz:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: V-9uhbqTogfyWmosn5vmPt5ThCJxFKzK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfXzpxRtjG9cBhw
 ImtHYeMzgWxRhqFwd8m1LCEH07f+hw0z8KLXF4bbS/gKnqgGoJnUcXHiMDVQ+y1n2uZNMG5c1zg
 PJrQedG4DjPuuvS2H1FTSyOydglm20aODzOQqMD3LUUCXiljTW1Zhc1WDb3lMOep6+0haNmCO81
 qzcvPrSXL1gDv7OELHvE+v7ZnhP53Cf20kLUGVn4GWoVghh+ZGsVQTzgoZt2PdhBuam99gAm+vd
 7pvhXOYdktljn/ddQ7ZrMxROO5sYxXxHnH/h80IGkrBR4KkqCLMM+yzHRjHsF0e3ahDBrigD6WH
 oXYQUAYNw3gNnWkE2inXZMEDxeSSij2rTGySigRd6J8EcyLuAiYy6Obj47ISVXShcquMA0h1ssX
 l9cVoCMrdRsTGkLZVMPYbt3QwuuLfSiy3kxxYvg0UPb5tMKgw+rd5thQ4IjBrINJvHTfLmJaQcq
 HPQlg0RPy0IO6C1380A==
X-Proofpoint-ORIG-GUID: V-9uhbqTogfyWmosn5vmPt5ThCJxFKzK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240077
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
X-Archived-By: <archiver.kernel.org>

On Thu, Dec 24, 2026 at 07:28:13PM +0100, Beat M. Liechti wrote:
> [...]
> Patch 1 always reserves the DSPPs wired to the mixers of a CRTC, so that
> a modeset turns off unused color correction instead of leaving it active
> in a released DSPP.

Tested on an Eliza EVK with next-20261221 and this series, reading the
frames back through writeback with MDSS kept powered. Without the series
a CRTC that gets the mixer of another one shows its old gamma [1]. With
it that is gone, and dropping GAMMA_LUT in a modeset or setting and
clearing it without one works as well [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, writeback

[1] https://lava.infra.foundries.io/scheduler/job/749265#L3965
[2] https://lava.infra.foundries.io/scheduler/job/749265#L5920

Tyler
