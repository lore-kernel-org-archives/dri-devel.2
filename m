Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D578606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hvk16mmq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jLgGKYul
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A57A111310F;
	Thu, 17 Dec 2026 14:25:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4658D1130E7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:25:34 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHBQV19392375
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=lQRSP/I+AhdywIb6BE7+X8jc
 eGN9Du8hTQmyPviiT/U=; b=Hvk16mmquqBmUoNA2r5T0RtJMBJ/FlRWxG81NJVH
 VMgzmuipfJjA23Vp91PYxkipIl1ePQJGLNQKDpZh9EEbfdms4OnIRuIZoBPdtLCU
 zimYAQ2LJA+j/1Nj0V9qtd+PTrnBBIVPXzipPSs1qM6FfnUqzZ+kj9lMZXtU38Vk
 BIc0J03tNZhbDTLuUQLdxRsoThmdH6Z+ps0cFQFvQ1dtBZijWl5KM7eMZBV4ssiw
 Qo6VpGIhTCeMxlWCPiDBKjWVSp+Pbwo+rjs7ZK4e2DDNQej1x3n4B8FAy3tCXVoa
 3EAEytBPSQtEuQxooJ/UeN5H/968wZ/g6/WAk71x2WVtRw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrvkx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 14:25:33 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a193c88deaso92103241.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797517533; x=1798122333;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
 b=jLgGKYulSXsSiZAovg/dlDL5haA2GE0QUv/b9Yn6ugLZ/7G2Rlt62OP/Cg/gs7/5u4
 tgb7XovUjENynG/FPwiCQ0YQsGMS28GnWxXlz7OUhVjPqHsel99MsqZ4CMPxo5lTcryl
 vFW0kJDenHfetKCTrtv5mAhE7zQN9VBfG2xef3mP/CJjx8YhvK2L+8j5qhkSWqahRhxk
 4iMlTeow0ClKxaGONzVnLzFjYBhYw62MzRDNUJFbscBu87UZdNCK2ynq9LCLIPA6Vcf0
 SzgSnpRWrRmCLJHOJGDDkmRNy7fgYUuF35BNbQIf1BNK5QunIl9fnGyeCzvheg3PJQsy
 F4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797517533; x=1798122333;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lQRSP/I+AhdywIb6BE7+X8jceGN9Du8hTQmyPviiT/U=;
 b=N6+resPf/vvhQ+5JLfWoyr/Z7BKARA0Q41IBDfXnQ9wv4dj3M9L+0oFdkOU2kpMx3Q
 x85oqLtyPU9/ytI2/VZunwUHuH8MQ0f+Ni3NSuH/QU2aVXWd3ooqLSTjsQBJ3ByF/wQT
 wMiSjC8bqBRZ/UD/bWvfaRXtnYNFn4NCMhOazrOjvAVPKaCspC9wGCNDVT0/ibdgqP6S
 tm0MkO930/RR+2unZnjZjgZDUnSkFN+oUt5u+F9llku+4qwUQX4cPOxflVNoRQRilsDt
 7KB99XFjO04uWk/54PM4RAmeFcHRQr+IINn30djO7uY9lcCCU44nTRSeB6UgiRaXrAX2
 N8eA==
X-Forwarded-Encrypted: i=1;
 AL+hErHbneurWWSmyl1NNeK0kPrsheRh1nR2GGHeyu0tVZBB0IPkpyEAsQSjA+IPIBA/Bn6VJhHdEaU93ao=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPIt4SxBgSrkylSorWpFzvFP1rgXWmun2IvvQ8Mpf1rXIlP8bk
 gZxRG7od+eItQNsZl3yb2pGfEY9Drx7Faqxny1EOH2AlH2D/VX7Cawp8S3sJ/sIU4hoPJUSJF0T
 cYMj+9pBJGhSv9WvxPvWMVrQMlQuyPtvU3O5L0iupNKnq/UjUvD6/MaU0ceowTmTHAqcUB8I=
X-Gm-Gg: AZFdTZf7PMFpCD9UrVbsby1oogVEyXx96vxP749uJ63JV2g7U2DgOd20tht/C0A0Ag2
 TvbP+F1Gypwg2q2epFgJSDL9Q/5IgBERisfRnC6JqnX70p+0jY1G7YOlU12VV8010pD0U3Hj9/k
 iRScO4KKLzb7mMtDaThX+Vmr7PxIVRu4bv9veqtEx1IYpni8wQ/HrxTzYxuBRrAZykrUWGL2uSa
 pvpAOzFc1l/vcbYn/IirX3K38jMKGNhUehSrtdHPWoC19umUbCbaQX2MQU0OMX6REfYooZMx5LL
 KPcf1QZGGnKWHk7t+us13q3oLiBg6C7fjaQUE56Y3BPHc/tD3kZkDjxQUh/vDm24f9x3DLObd9H
 iBGp9AFUusNolyF2PgrPfTj31OUs5eFJ4Y5r4yxdycemdbhByxEd5ZzKOtCUvgGr7OVz7lRqd7J
 Bz
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id
 ada2fe7eead31-7dd6c311dcbmr626513137.32.1797517532508; 
 Thu, 17 Dec 2026 06:25:32 -0800 (PST)
X-Received: by 2002:a05:6102:370c:b0:7d2:7c63:5a08 with SMTP id
 ada2fe7eead31-7dd6c311dcbmr626446137.32.1797517531790; 
 Thu, 17 Dec 2026 06:25:31 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm217028585e9.11.2026.12.17.06.25.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 06:25:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:25:29 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maksym Holovach <nergzd@nergzd723.xyz>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Pengyu Luo <mitltlatltl@gmail.com>,
 Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <wnpnf2d7kceyrenbt5xu2pl7bhqexa2hggtcvo2eljqtcmnve6@wqxn2v4wtbb6>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX4y+vvkAQfoLq
 5L4UWA5TgDk0ROQmosW87wt5pftW29BSVcHucPpK1qgFFu7H14/NwXX5dJq8WV7S1OBAPhnHzAt
 XKviroLaXoUZBS4/NwmSSiEo0NRGz3w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NyBTYWx0ZWRfX+5NWGQ9ABpem
 EZU20TNP/2b/7hRwHkPVpcdjBjpiQHURjhldH1FBN+LndKH3xrBTCRsen/dSIiqgp0rJNz9mgj4
 F8nGwjgof7kfm3SAh+E7W3cW/99SYqHoJXXWARO6Cr6Y6vLYx6Aq6W6AzkdE3MAhjvhNC1PJkSZ
 ymavEju2ILH+zF7HfhXsZIH3rgeqoZHRsrwu/eRZ9r2JA+fRCPPm4O0iTrPIbbxZf2kGxdpUQZb
 Ta2+XGzBfU0lMHFAhututU/EFmivk7Vq06k5vyKZT8YDDUu3IrZXLIkbxTDKfKpkQwK0pOsxIO7
 70ALfF15ts5TkTdwbCaqJ4FCg2wYL0iQC4b+q91OIgBSStIKbt0LXjdPQp69754DE/BaZDPW2VD
 h13jjVA06d8cNbL76yb8MmQkWVrj+HCNkm8g4i+lafpbROlyHr70Csivj8Q55I7CJgOR4LF/Zt5
 JUZn1wEdgSbk1H1Jd0Q==
X-Proofpoint-GUID: l5KJmdZ2QTpswDpMPvz6n6Ps-_GeZM-i
X-Proofpoint-ORIG-GUID: l5KJmdZ2QTpswDpMPvz6n6Ps-_GeZM-i
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23f0dd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_rQJ6ve5AAAA:8 a=EUspDBNiAAAA:8 a=alfxzDfSl764oHwQ5EAA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170057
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

On 26-12-16 12:27:07, Maksym Holovach wrote:
> Kaanapali has a second DSI controller at 0x9ac3000 with its PHY at
> 0x9ac4000, fed by INTF2 of the DPU. Describe them and pass the PHY's
> byte and pixel clocks to the display clock controller, so boards with a
> dual-link DSI panel can use both links.
> 
> Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
