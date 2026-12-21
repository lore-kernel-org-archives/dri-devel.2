Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49142606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ffgVwHxb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFvTpDbc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A624310E43B;
	Mon, 21 Dec 2026 11:13:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39CF410E3B4
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:28 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9nwjV3837545
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=; b=ffgVwHxbW30FnANU
 NW6gKHRDBOTJU8y7v31rzDIJ0poLGFyJy7m+tPG5ruFeezb/aGzrJqKDzY35qF0y
 RJxa28d7AcQBXF/0Frwradz7Ti0dvW0wm2/IekflVuV6jywC4hIHBciUbT9daBTt
 qziZZZDrSFwDKoH4MOsLWg88B0d4UUFtlq/8k8CKkUDCVHopOoJ4zeTiSJqVG7OZ
 1jcqzvVbrjlWHgbRHkXV1jLjnknrOkQSl1yHcjLpHYQEMMKC5UOj+vnDDfayuISH
 IsyeeuF6NglpucAOMldTbKI5+eiYc3Ta5RVgxfZ6lsVZbt4nq5iqOmWsvJuMd/JG
 LyUYqw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s2y7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:13:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5608667b2e2so846111cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797851607; x=1798456407;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=;
 b=BFvTpDbcDBTYk2M4CFyvKxIvrVzLXgzhMlER80TnTzLMwsgbDkVkCoYmuxQ703WNYC
 gMu5nIylPaorhAyx9nP/LsArBAHNaax4XneqDA49x4Q1EWNs5YSgcZ2Qp3j5l3Hpyn18
 N0BItOZsvflR7EHLf4Rogupn+Gisx/VnVzjmNh9hlwxXD8zzF1W3U7N9DoBLTlP+6X9t
 XhZOFgSceTjPsm4LbjlgnMP7tbmT206DuHjRvX1mZQ/3aY34Nfw/wK642C1vo5g4ufC4
 L5yjLbEpVW1q3GG7fvE2A3QXTXz+mpwiVlIR4DnwOvKvNcQO7c9CueWDw7L59umK1kv9
 8Xhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851607; x=1798456407;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=;
 b=AlwwCgtZtqjZK5WV+cWLkLbvvhbP07fMf2yhnvIdgR2mY0XTJky2jqoPLWT2wX37ka
 t8wrb0vk9+j0wWMrmNitGu6O0TdjSyqme+zZ0BNQRFsEGBX039Tv/L//kCiE3sHJVUpy
 kSy+9oK2KihXS5oMGXckSNhpWZj/SjlSHDaYoxikBXM9Y9pKK4BKPAXgh763qKAp6Jzr
 oY6h9LgKceFxEl7TorGxPZ6Ha+BHEjHFMaZVmlcUfD1xTp1f7PQoUT+nJep3jlOf27D9
 OhKF5XJBBB7rVfxe486x+lmM13yobhPmd9CK/9hkLwAJG9zq6BQnfe2xHwa6Hti80CSC
 OxGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGBAUdF89/nyz8+eJFIFHwHulc5SWGh5LbeN3HMKDNZNvoOQiPMqT8nJtco71J4tFnZIpofLuUBNvY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFf+w2SNaLONuCzFDuVVO19eJLjzTaia482IeeS6x+EtGCgvmxh
 E0oFW2y5KzcoQPSWnpC1bYOgxCG0PCNeaWXgIKDMGLhBYlMJF6EJEJmQmdtqayLb3G2rQfclos9
 d4v6WAUh0GDJyDYxVeLb3P0sV5qL6ql2v+/xv0AN5Fqz0xmRiv2wLOg2487AU2Hn1HIYwLN0=
X-Gm-Gg: AZFdTZceDIBD4l6qX74b+AuhAHAnouzGIw/tHXvCF8r9a/fGOis/jWv4BG7OmlkLc9f
 WcL+R09mWq/jrFAkvA2iSyQUZQYepLBsfgYh2cNFicjhq7ZYnG6At8M0FQ0yGVBvclsmPd+XgMX
 5r4uEydDCXFNlllWKnqbnGwXXH3r3g48xI48SYJVRmxf7/wWL9s8BydV6d1rgCTqjPzg+WRt5It
 zawshTshB9OsGeaNgjOM0ITIJMFsJ3X8UD8v0y64mAsHBtdx95EdVg9rLpRJDt48Pno2s6p1p69
 oS81eBF/By66d6WtB336SNslP5+M/o7AgHaXdKZfIpn0hvV5gN0KQ4JBsMInbDOPoMbvyR6Ve/e
 vFEX6n6NEIVDgWvbX2B+/tv/27Yw/zVqF58bXvKA+Db/IvmmnBGz8JVEKKWFYyctp4ClV0elfH2
 PqHXYU8A==
X-Received: by 2002:ac8:499a:0:b0:560:8226:7a1f with SMTP id
 d75a77b69052e-56082267cd9mr33641231cf.3.1797851606472; 
 Mon, 21 Dec 2026 03:13:26 -0800 (PST)
X-Received: by 2002:ac8:499a:0:b0:560:8226:7a1f with SMTP id
 d75a77b69052e-56082267cd9mr33640691cf.3.1797851605856; 
 Mon, 21 Dec 2026 03:13:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3312sm168086566b.42.2026.12.21.03.13.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 03:13:25 -0800 (PST)
Message-ID: <cdcc48e0-d52b-4602-8962-0fc859ad9777@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:13:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres
 only
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
 lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
 sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
 simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
 jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXyXFPsd+pZZda
 pFX8exi9+SmHsddHUFFamL+wbZLkELalkxVmPBA4jmGUjNDxdca/zOy19H07GprDb+MM/t4rWRQ
 e7Ct/OOZ5/D9h2iEyElSM4Vr7o8vb38=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2909d7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=e_zESM2hX0Qmu-9m90sA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: oaBsTk9MWGtNFnZmmGcUDZYwv3z9eABT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX2v5z2oP8hjFN
 Ui+iqNDpH/bumFsyYqVyq3QP0eJHhfldvVK4iGuNW9akyK7ED1h1O0NNyzyAKDLLkIHRDcVUMS4
 eKUVj3eGOce4yNX78gcfJAgDfTP2fxm/rA2lgZvclI3p+I4oEypsCelEicoCUWI7izhp4/WkKtl
 3JNJswNs9CUvzwgLh6nih2ybLt/tKhNQiaOBWAVNSEWrGzW2ot+mq6HMF6vHamUCJdN8UzuNQlO
 X4imfakTroerprV9UREh1xbHasrfq6SYANlUTjD9ckQLOKE9csZlopxLSQmLa74k1GpglDfVQsS
 g8mh9FNpSFIxGxGSNWUojSB2NY9PdBgGwrsINByfLyZNnQN2ocPFSGWw27DBM074B+6ZfNS06fw
 IRkYWkjERk7RjMIUfb/G58Ji3nkRR5Z8yaQiHH/zlcHF03iqbpEk9mJIe+ZxxmP3WBp6LquAMLp
 48A+LcF1QB4sAk7iFbA==
X-Proofpoint-GUID: oaBsTk9MWGtNFnZmmGcUDZYwv3z9eABT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029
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
> msm_dp_audio_get() allocates the msm_dp_audio_private with
> devm_kzalloc_obj(), but msm_dp_audio_put() frees it again with
> devm_kfree() from probe failure and remove. devres already releases it
> when the device is unbound, so the explicit free is redundant, and it
> happens before devres tears down the eDP AUX bus.
> 
> Drop msm_dp_audio_put() and the now empty
> msm_dp_display_deinit_sub_modules(), and let devres release the audio
> structure.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko points out we can now drop msm_dp_audio_private.pdev

Konrad
