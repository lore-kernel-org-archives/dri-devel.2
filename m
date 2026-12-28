Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F736606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6077MiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BboO8k5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFCFA10E2E9;
	Mon, 28 Dec 2026 08:32:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C656910E2E9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 08:32:21 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS7pHjN381445
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 08:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=; b=R6077MiYxWw0HbJV
 JuwtaOQITciBe0ePdiPZlMz7bGBuuzOVzyazgb3MdYEahvT3YfJZ5VlfUupUuQd3
 Aa042WJuKYptNI4oNWPoK9IpMzhsQPg6yA453YgHKiFFYe3xeNUHxhT6DB+7cPX9
 zUGBcLxJjSkVJiU7Of670m1y9Lyn0She3je7QAC8Q04eC1yu8/bee0oJl8QGZIrz
 gKiw+NunoJ4N4f6I7yYLf4MCL+twr67HbK7yPvdGAGMkH5GxSqoDbmMJUglqpzlw
 gT/mCIdPXI3oBCHtVoBoPUYhMw9MuTeqhuRadKxxQHG1VC/l6BfMxthaNq83eMBQ
 nTRDHQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns4h4a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 08:31:51 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e0d2faaaccso4051600b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798446710; x=1799051510;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=;
 b=BboO8k5F8n0vYe+mGEr3LuItCxi6jzvLQ3gpdGIh4PS5Kf9Kf2QZDxnBrtEwjwYVLS
 qMdXixstkQkj9zod6uPm4jMLa/qV/hfD9ANTpWm9KozcGN1AsXitL1+YEVyGhmg9kK+G
 OVY5pJGzDdeiEhDiE32CYvtMDWoOLHepIxpeFV6OakZixLJmjmmQIr8p++huuaiMMmBE
 h8x0+ODPpg8KbD9acc57gX6TedTVSrwjHLzEZZ1quqbCMBd1TLRh9u3uxf9WO7JPqlxv
 ZPAC8Gfm49kIpOt91CjKN3eEUEuVf9eaQYf91el4p/uJme7ATm2MR5y/rtfsAm1Q8Vn3
 b1kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798446710; x=1799051510;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NhocWNF9gKJZb9WePsPvEOaxj16rpfnBsmCedhaQ7MA=;
 b=R1CDnokUc7S9LSwRmD4O6vvQ4eBu2hihZOw9lJq2DeUz6DRAO7/zZ0fj0PQ7GnyTaW
 CqTnxgWcBENmThpkO2lobwJ+ym3PZzYqaY23nz7T6zGsxcTpB7gBwIzGE+/CII7tH5x1
 KaVFmu6nxe1O24KLVOVli8eA1Z2BcE83G7wUSVxWGkIF4ZVFXeqeg5NOfuh4PNXw4eZD
 nRJnx7VlGnNDmymBAN+B9WlC0eaXpWXsCdJD5ZWJ/jk59HWH5dByWMnahC47nldKTzLq
 THysuPijX+14E3UCzJ9gdpzYAm7O65+Wa7+5SK+yOguE40Bx0llXrzQpCheNmTnyKDiU
 y6Ug==
X-Forwarded-Encrypted: i=1;
 AL+hErGBU3axkLQFvAZ/lAtBLYB3lBdrzl2kEiOn2MlbgLk+ruSV0b5exVNzV6bxim8TW+NKwW4DIcVtHpk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHO/WNi8zn4jF7e4E7n/JVaA0qUU6VPvLpr8gq+zF+A+Q6mi0q
 j+YrR1Ty4JkyuFF6DLLwtSIENoJEgcVF8o1jFVf8EgU0mScHhEelG63rk//gq4A55XmHbehUP1F
 p5iOB0IJDxrl8AqNHjqCGhWs24//N4NMHr7YlOYH0MetHn7tTxCnBHkoIki/PzIMIdx8OWc8=
X-Gm-Gg: AZFdTZcW/iL1EpRhjof+pGBSE5TcWeNUKpdQUUFT1lhwpbKKu/fGyYbDQAlhjlIGYod
 4djH79jyuItoBIvq6tmEQQwG66KwkFKg81CXSIQiJeEZCnYyU+l/92tlmdrRNu9tiuEWSZaF/SM
 taLjWi5YYugvb/sbpV8PXqpxNwGtOD5Z0NU6YVzSf9PFNKmxX5zkoetTZ4v8Px3DEYGhvjdRC1i
 MoiV+t8z/IfBJuBtCK1BKfWmJN7KgGdmWfFt62J7OSZQSydqx3w//vXEH74dht25X9We2bbutyv
 djBT4Lge+twfqYuDqK60+VL9Tip1jmUXMzyN9IhhaS1nHgMpqNSyZwDSRRE75dP0RyILq0r9e3r
 j8LV8nyvpX/AVvOPYg0h0diIYPwFilXzDY3UQsiU3yE7Hjba51nsHnQhdeHaphZ1aGEwU/AzET1
 TBP4mrKnaU+Ko=
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id
 d2e1a72fcca58-8f274bc8144mr14885646b3a.8.1798446710213; 
 Mon, 28 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id
 d2e1a72fcca58-8f274bc8144mr14885625b3a.8.1798446709703; 
 Mon, 28 Dec 2026 00:31:49 -0800 (PST)
Received: from [10.64.69.173] ([114.94.8.21]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623c3casm19599703b3a.16.2026.12.28.00.31.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 00:31:49 -0800 (PST)
Message-ID: <592b9f5b-d804-42df-9629-ff7592ff9801@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:31:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>, 26rote@gmail.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 jernej.skrabec@gmail.com, jonas@kwiboo.se,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 luca.ceresoli@bootlin.com, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
 tzimmermann@suse.de
References: <20261129232930.353-1-26rote@gmail.com>
 <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
In-Reply-To: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXxf+UHjKXUjFZ
 g4wx54EogqFoAbs6rm9GuCoAFKc1nAZG0Z8cdlMy6fLUrghWI053EhHKPwQuQKqDQXu6xF0SYhR
 HWIWHbIoY4DlBPPUIPmgZRxARd6ThPQ=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b321e77 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=maTbn_ODbrBSl1_CAPQA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: ZCBFWoa14nqbWNJlh_npWD5YWN1P9nCX
X-Proofpoint-ORIG-GUID: ZCBFWoa14nqbWNJlh_npWD5YWN1P9nCX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXx8YPHg/QLjoN
 GDZbzSH0eyyrn292zNdqy1cynF2mNH0MnJJmABzq5IrQgDudw3G8H06lNnT+eBwVOyFtNad/hA7
 Z85PaDTvMWOwZWapafXP7nyIuesavDS9k+jDC0f/kGjMQewXLD+n/gcHYYsLE1IuiWva9mQ+kQs
 BCvN3qUbfd5iIhrZBSqbiRFFXdhzwIbLzk0Dkj0oRjSKYFroDwOrG5yJj/yKzRF9JDRCB/GQHK0
 KSOe9qQ6pqC76RPg6BmmOscsuBwcmcDA2WffJgPGrhU38U+bHEE5xyPP7fnrdsKqtPwHHAd97XF
 +ga62d5erBqla1/yMQYXet7NnxQ/ZPnFrekbRNex5Qo9CiS1gvzLQ4kwlrWq4GOAhsOqtLhbntE
 c5fqK+ROcsONzvUWt6s/Vwv0LX1dxjUQ2GXgDb5taerfd8nd3E9M8dbPAAbREfchmsBXX6J/atQ
 fTirlmViQB9al6AE6Mg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280032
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/26/2026 7:59 AM, Gianfranco Mariotti wrote:
> Hi Yongxing, Joonhoe,
> 
> We ran into the same issue on a QCS6490 board when cold-booting with a
> USB-C DisplayPort monitor already plugged in.
> 
> One thing we noticed while testing a fix locally is that caching
> last_status in struct drm_aux_hpd_bridge_data still leaves a window
> where the initial event can be lost. Because drm_aux_hpd_bridge_data is
> only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
> fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
> probes, auxiliary_get_drvdata(adev) is still NULL and the notification
> is dropped on the early return.
> 
> Putting the cached status and lock in a small wrapper around struct
> auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
> that and also gives a single mutex to serialize notify against the
> replay work and hpd_disable.
> 
> Yongxing, are you still planning to send a v2? If you don't have time at
> the moment, I'd be happy to send a v2 with your Co-developed-by.
> 
> Thanks,
> Gianfranco
Hi Gianfranco,

Thanks for the analysis. Please go ahead and send v2~

Thanks
Yongxing
