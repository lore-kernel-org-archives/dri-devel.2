Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B773606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnmlsXrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bfv4hsF2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E6E510E952;
	Thu, 17 Dec 2026 07:49:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C31810E976
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:49:48 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7cS3E508755
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:49:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=; b=lnmlsXrYElaebmhO
 4h9ntSpcJ8Mp7ZSD/V8/eVyt66VdW8DWI1WjthW0H75GFb21Vy/td17DlMga21YB
 83e1eoou22eC6LNxXI7YuVczuZQIsn9mmSlNXryTUxVM3zWxNN8Lk7aJYUolxCn5
 jZhU1PHZPQ5nBhQJAIb7Eytgp4+wNWlkVbhMXpCkurgxA+wksiVkLqdaEdicAd+5
 TG8tIBE2Rws5YUYYR7c54PZ3WchBnA+jwcjdSKCF6Mb7qANNoCtWFaTJFyxFX07f
 x6qR8a3R4qjQxOezJwRCpxJIXe80ebJD2deBamf1R2HO7zEOby1n6UE2p6hyKE+G
 xoUGmQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2j7a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:49:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso489477a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797493787; x=1798098587;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
 b=Bfv4hsF2AR0KAGgQ3YlcnJELAjsUwEBbVUlLNoR2K9B1YyeGvTRdfrTb4AQc6fA6+U
 azOs5lKjTm9Ho6RJZySulSL1ck3BjYLRymYNWSq00AZ54ShYicG/IfYi5aogphYNRnjG
 gHM347y5ZskAT3eXaWKm96YwNdWw/KKKfivqWmazbIjP1FoUSZIKdFNM6+ZG/LgJK5y3
 hPPzzx9iExd4oZ4ZtndoxIdB4ie6QYKgslE4fxw5C/pZue6nzG/nOCi4+LbW1XWY009q
 8FrGJ4XZzmtX1iobW+QLbASqzA761usFwcNRNXavmCp5m4AYiQ5NGMRE1ilrLQtnxkHA
 pUjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493787; x=1798098587;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0re9NF0LASKap+spScehhgbM81kic+yQIYU8DHmuCB8=;
 b=s4bY+qi5BXaGqW2l8iAkYZR6Du+iyCZOP8lgatJNYY8v9HFxt8t0VicMOXyt3QIyps
 4bdmwl2Ga9nsVd6ezcw5Oix1RZC0yAFxi/Yq6UmvUT4ewAboAqmjTldSzRxUyGKJKrIt
 6c7iPnQ36CcbF1YG/tCw46IflKH9T/7U5u+UA6nKVYev+x2g5P4OhOU26rjyIa1qZ11e
 tNd771CRraA1KjOS5C8S8/D1Q41gsSKdkT45uEVuWTC7N3C0hUIIIvMfcmdSOvsCMTkf
 LsNV+7aTdR5A556TRz+56eWz9CXCrJexIGLFIKDmxsPV+aa1ppox3lrnUQ/RmKJYkZEG
 z88Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE9fd/+pNrI2cL3PiDh1g/xHuhfWSROxTywP9SVBPd3eQ+Q1IDWLZTIrQWL3L138qsSncr7jvx1Qlg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFeDdYfPUBQZeWHNZp1v9CQfnk91czpUbSuMObaUQjB6iuPXDah
 hy8nMIpBE2jAp9Y4N2OJAspRioFEhkNkU4gI/Q5RsEYLoddANIToxvyGI5ZLkZzvoAyKalY/1ME
 szRdhJk0l0Zum3NitOGvILekcIorZU5SPYNXctqUqAe1sGWA6LW4im7IqIIfAAzcnU9JFMSo=
X-Gm-Gg: AZFdTZcewkl+KKVdSn1FELzYfeZjLqonWOFqwm+LcVCXR6Qq1RVmCPpNOsv2ast5whz
 8qLpGSFJhDWvb4OEtkXmLSDHhgsGpYIbz0G8sLucVLBewpQcLU2aXXBd768qlwcxLECmOQHdQYc
 ZYrgP62+mk/CkO5cjoNFZSlAV8mKo3C1vXUluHE2mBJGMPzF8LZlJ2/8B7BY8q1wjVchncDVYfN
 xS+0svJvmHnRu1oUzXuelTmzBLd1RKH0NEaK9l+0xez5+bTMPe6rppiIOltIFQbs1c+QiYaAZoX
 pti/V2R2zodH53GsBFiAHFVR+esCAYEtWBaOgLN7RW83vCGCulj9Laf5Q8Cx3NDx4gehb+r+PiA
 UaxzrOp7mp+A4ZynXg0qEwqjX0S8TD2CUJ4PIsHm/S+5tRtE1RlnotTZdTp8vnwaE2jrXDz/J1s
 Js5pKW6XsprwFTkauzLWl0Xv4TBq/rA+XklA9E1BWNMEYPXQnzp6JI6A==
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id
 98e67ed59e1d1-3b9701dee27mr793144a91.52.1797493786751; 
 Wed, 16 Dec 2026 23:49:46 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b9:5a5a:89cd with SMTP id
 98e67ed59e1d1-3b9701dee27mr793109a91.52.1797493786263; 
 Wed, 16 Dec 2026 23:49:46 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6?
 ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9457f8b5esm5375588a91.0.2026.12.16.23.49.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 23:49:45 -0800 (PST)
Message-ID: <025c01b0-7b22-4b85-9ea5-57b2c84f2061@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:49:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
 <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WGiGioIcSI4Bbc9UZrmptscMp4eurRwf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX5vXgpelJJcwS
 zaAhLjUopNELw/nXwWSbLQ4Y5p6yuVH+jk5KysTVAV/tkGb3dgZt+hKajuT9jvkiV05yPwjPtzc
 3i8WLxTuCmJ4mTcRSQiSFHz2FrznR916RCv17jJ+p1AFXuIegq7YjpD2iedW7XNriYGhrj2tFfG
 OcBk7l3q4ITWoSWvJGe//THOJirkWVoiKubZXjTiElI3XiypPd+Dea3a1kj5PIEY0fDqq4lWi3U
 XKtZdBDF/C+yEVIe9qtzlUSlytMpEZx+KGmBDQW+weU5RboJlMaxKE8oTX096SyT9vksDfFUqe9
 terH7eySM6lRV8dmddwPkG7MS2dbclnGtVGAxb/DFY02w2T/esErGKzlLTXQ8fVRB4W+lCBVXAG
 gVdl+hJPhjwrj92RG9zQASONxPZ4x9MoM6/+1mPkCF/VT4sAzmfEOsDKUkOlaf+bD+Z6E7J3xdz
 TYCPhlxNbMKWXxUf1Xg==
X-Proofpoint-GUID: WGiGioIcSI4Bbc9UZrmptscMp4eurRwf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfXwl3fEJddTMHh
 KjQKz9Q0NjZr0gApqPoNABCv29gTvWetBFtcON4FWO/qdP+6fPCTJdNHLg5mz859dnQfMCvcaMs
 +DN89lX62WfpkNzbo+OQzjgarq9tfo8=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23941b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=5dHLMf0y6Tj-fdnmM_MA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170030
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 14:39, Konrad Dybcio wrote:
>> +	if (hdmi->extp_clk) {
>> +		ret = devm_pm_opp_set_clkname(dev, "extp");
>> +		if (ret)
>> +			goto err_put_bridge;
>> +	}
>> +
>> +	ret = devm_pm_opp_of_add_table(dev);
>> +	if (ret && ret != -ENODEV) {
>> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");
> 
> ret =

ack

> 
> [...]
> 
>> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>>  
>>  	if (hdmi->extp_clk) {
>>  		DBG("pixclock: %lu", hdmi->pixclock);
>> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
>> +
>> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>>  		if (ret)
>> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
>> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> 
> If this fails, we shouldn't continue

ack

> 
>>  
>>  		ret = clk_prepare_enable(hdmi->extp_clk);
>>  		if (ret) {
>> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>>  
>> -	if (hdmi->extp_clk)
>> +	if (hdmi->extp_clk) {
>>  		clk_disable_unprepare(hdmi->extp_clk);
>> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>> +	}
> 
> Can we keep the clock lifetimes bound to the runtime pm state?

Is there even runtime PM for the bridge? The struct hdmi_bridge does not
have runtime PM as it is not a device. Or you suggest to move all clock
handling to hdmi.c and its HDMI TX struct device runtime PM?


Best regards,
Krzysztof
