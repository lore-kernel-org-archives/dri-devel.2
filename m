Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7E2606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvA9wZVI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktd7SNS6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B5A910EB02;
	Thu, 17 Dec 2026 09:28:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50C2810ED25
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7cCUB2944082
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=; b=jvA9wZVIHzqA12lx
 nQDVqX7Vn7JnxS70mCTzf/pPbeubXx+6qK2DG0j7xW+VNAu80dAtG40R9e3zigbf
 fkmiAZTito8itmfjiIONUxgx/CxdqN2DA/JLW2WvzobbLyY4sY1eioIjwIsRCV4b
 OOAiZrkMWTG6wlE/y0pbsQLqkJ7Lf68mufRYtVqF2hwrg1Xu2Wm/MN+7DWK7oCF0
 ghskvHOWeD8SHjFhZxYgOM3698yvBpGXUMdgjuXszZtTSseOmqkcbDJNVs8USGX+
 BgjY2LuMNBVVH2793ovAgpGn0FYnD5S69VaekcnYFq7aJ+4qkY35MDUiOqmOrIKr
 IffcJA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghcjw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-54e4ecd1b4cso1594101cf.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797499718; x=1798104518;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
 b=ktd7SNS6bZ2TrFmgOlAi1Uk07+bmR3ym36Ea4gP6wGpEY1kfTsQORANfxkCLyLeGIh
 ptB7XAthHWPOTeHggbRaetSn5r6zwz3P9xbgqLEesw4QGOhPegRqKQgMurUHYwEp3mSI
 +cuQfi8p9VbfBilS7DNsA/KurZAxPKTvgrndeANbb+La5z+jBe1aUpRD8eOxEYH7swvC
 AAfDbfkBLougrSmxQByZ0JctBWvHeMnpW2LsX0GNyptsWwC+BVvvjdP1AFqfnxJ5GWFu
 zdGilkcqIdAMstukVEVtHbN3Q6wCbax//yjraeq7ad9wPKPlw6iQNLpkNnVxYoV02GF6
 /W0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499718; x=1798104518;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bb8dcDlHlNrxOSOSZIMmRKgwjHId1XH3BvnC7k9MQrU=;
 b=Gg326MAkNHGdtihHfJV+glzPdvnBAdneqpgpz8//9ygLPtXIV7XnHJ2dJn/4hhwQx4
 rb8FwbJ8pW+R23TTHMKjGZtLVYzDCc33a936ifE5anIwMUrx0/s0mr+xc95ZpSwLlIxs
 p+GWvTbavZKqZ4is/9pk8WEPxlF4v2hzbxqSQ9V7TjvEc4vHZJXKmLHulLpgviPfnbwX
 9BkvnzgcwlRT1jTz3V7sfgjvoy0qDM2hBZh3UOeiWZRz2ltI+gebYPz1Ko9ZltUPQhrm
 iJvIPVqbI5WsqzXt3sjY7gqM76u2ycImkC9iUTFF/mCdb8FnP4DSDCMEUa88QsHqJkWG
 Sa6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEGMoLCJ6Ql9rC9k0xYDsCQtenjTUuwfwwupOcEBiK0fjmUM0AfY+AkeUrcFBzugTrsIhokNyl2NLc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHEQgySf8e2Mg6sbxLfcxg59JV9qXAzVSlxbnDnCJXHqlq66sCm
 H3ZgIpPqiapT8cBZ2C/MEy/2ge8qRB37awbuaxSnMRjAlWzsHraDUaXlx6NYGUgyKkqGofQotSS
 Woj/zhcQlpp4vTcwW/FyACYNRDSFV1g7pM8TOs06LX8Kuz0lww4LBrpHDOHwzAMGJt+bHiKI=
X-Gm-Gg: AZFdTZfTR3WLLWmCoNfU7jdKf9YkBC1PHCKlhYyY5r1wvxxcx85BUx3sq9p458JGZuk
 xIR6Pe6wu1Dx7kj2u74+dwyUVYkbbhcsS8L5DyQP4Mw80kbTujmbNOtzPAjR5mxSbkyxgggx2kY
 TenkYUrw8mHYjLv8B7T1xlL1ca+ieUapsIi31OI3F5UMq8/WwHSeDZdE3TtQ95qJwKBE+mfnS9F
 ROgl+h+xCgnxjAtiSdcN+ohw/CBAqMU0+E6zZc1/Cjab1sVAy93KQ+Kg3kplMJc/RY8Gpt73EZ2
 3paQ9QmHDsyysjeVJsdU7y2jVbOIK3rm8QFXUhrVbYxVKZgsxCapJFaWGplwCtWiOZwfGob3Bz3
 H7bMciC1Y1zmHxvPDmAuK40qaYtolA3p29dfNexcVFD5iNjX2BVK58GDWDvKBEeVFWIkK6KeLOJ
 cTGssO/A==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id
 d75a77b69052e-560508f60aamr19064621cf.3.1797499717567; 
 Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id
 d75a77b69052e-560508f60aamr19064341cf.3.1797499717098; 
 Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c9b89630bcsm1407693a12.23.2026.12.17.01.28.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <c8bab8b9-c20b-46c3-a388-0b678c2aa2af@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/5] drm/msm/a6xx: Factor out the common BCM list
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
 <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-4-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Rm4GFfLRbQMwiHHf9WU5JxO6uTkCTPkV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX+Hn0G7bt+qAT
 3AMoBya5MQfC9Y89IC5PTE4YYuQ5gsQmcO730saZ18RbUMO8fwyxXyfF0ZbuGCmUixvyeQn3aVY
 qPazjIenWGWf+y2dcOwJ4hSiNw4NqRWMPTOdPPUGBgke+S2lwldmoAhrxWnAgrRfm8Yi7RjIR1D
 YENFY7/Kt6iGqEaN8pBy4jp1KhqbyjUTkD2sleVnOCthn/WnsY9UJLF4fln7jdMHg6aJMFE45t6
 dDvoXdHJQ6lPqO+XZtAZFXIf7POdpkOj9Dh0sHpIPmt6hIaDOwRofQLdEQX9qguV/Bvsel3TDLf
 DrWcdBaOZgW+rrWwSYALctVfE5qsQqfeHspN3+/Ys68haZScD4ll9QO3bClkFmTu3Y06J84yULN
 9bAlkv0mbKg82KHglfEC/4+v4X+ymVcyxt/Qh5muD9sW/5Sgcwooob+NxUHMKNGyvgckdiVw+du
 cx7ygFavJJXhDqx0xXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX6tXAK+bfD63J
 7RFelfcMGHciUkLfVxlLLe4DJGmLSAbELXvhgSw4cuRao3uOovxFFFv+9NbqUC4Rs3A7ni3NSqr
 PqBxd9kvLaNS/CW1X6QT3Ru+L46RmNE=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=PGLkrGL7x6EnqILGgB4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Rm4GFfLRbQMwiHHf9WU5JxO6uTkCTPkV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037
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
> The A623 entry carries a list of the Bus Clock Managers it votes for
> (SH0, MC0 and ACV) which is the same for other A6xx GPUs. Move it to a
> shared array so that more entries can refer to it instead of repeating
> it.
> 
> No functional change.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
