Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254F4606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jasPqO/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In/pkE6x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CDC610F192;
	Mon,  7 Dec 2026 10:23:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAC5D10F191
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:23:11 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7A4QRr4112503
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 10:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=; b=jasPqO/92snkiJ1L
 4IsIWjWheTX337hTCbV1lPcMh5Co+TFpRC5WgCEFoCgHUUfstQKlkgn+t0iptXTU
 BRAffcDzZt2pGcCPLMq+7r2QaAk1rGxgjYZRFOq1SkeDfvkWCihNg/heJS/l3JdA
 N6AJNBLorEpMkVyuGipWvIyhllCnVdz+QXVeJ11q1QMIk6f+P0tjYPWmNQN51ZoA
 8ptL0KG9z+YkiPvJet8CoheH+vVTty1dF+SAXJxjT47oQlnsrpnHE5Vz1ClWxTXh
 GctTBbTs75rNW8wJnUmVx6vQbz9O+ESZTQjP75HN5Pa+8vc7V0VO99YR0wJQ8ky0
 uGoS7Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt025g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 10:23:10 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9212f132d16so4692996d6.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796638990; x=1797243790;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
 b=In/pkE6xfoxCsD0WHouFKgniK+uLxz6NZzmATu/R1k0Nns/zw/P4JpE1K8fWMNso47
 X7EyWeD3CwmKKPqTIeDIFMzpSAT7q7WsJmg1HvL+vTWqFRbba5IRxXOvEXhTWnyEduaz
 OC6G3nbR6lyM4uYrGOd2KSlMRKwe7sG+mibzM0tVEoYnl+uxr+eNQsydRYOXng3bDOZZ
 fe2JLnd1bLY/Zdvva1tt6RUb/JoMo/aIz1O6HnQ1bHM25bCS7haRC32jRDvQqiOAVb9N
 P44QQlw5lu/IQw/CHrxn2wjMvvyH7bNtqswLPlBRXkHpZvMsZn4nLy6Baqzi4N9picLZ
 uwDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796638990; x=1797243790;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
 b=ZzIyEkIfefKKu54pV40cypQHj1X2WqbsUfj9EmiDVO+yCnAmJY8up2B2RslZo6wUdT
 D9xbyReXRS5vU8xRaj45g9mwGdN30G/5WsiIIzxzWc39+ffH9YgjNF2ffGaLf6Ia/PMY
 JuNviWugcjYSeJc9lKYrsM8y+/6nFDY4/IW8a5GZSiKZD/ChMX83puNqU+akLO/mz2HJ
 pIQIuyuJRZ8xP82ro3gAcatC3AEndLYJ1OScbyY9AC6Rb4N7YaRh8+AGQhMZpSUiXl9i
 28m+y7ww0Cvf2JMSN7BpIGPlC7unYSKJb4ZuwQVNsVZuTKm8DPlc6b92e8+dVWi6/ZbI
 +ijw==
X-Forwarded-Encrypted: i=1;
 AL+hErGIgezIJrwsawfwB/VGSKjrTzz2GJsx4Y11e07yHixABZ++UHabEL0spO/EtU3Yeob85HUaJRqzDNY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+OhgOYoKT0QWif6khKBvCtmirRHkNCR4nfJYh+9GBHzotJoF3c
 ckthMEM8UKlGwDpKRL86XMuwbRRX9FlykG/6OUpDLjSCepm4t+rB/LxiSAKsbeLzFI3wjbZKCa2
 Rgx2IIXCd63WZr7g0TUw+iUduNTAQ07qZMbvPIRKNL9OarEHM7LbPRKS3GCAnTbgAVzyDpeA=
X-Gm-Gg: AZFdTZcaoLOUaXGNG1Ln+nCErzBz2+EsagV1PfSNNyMKZWMhwGvYvXgeNQdG/sQfOQW
 zr782ivS+MA4uGZA/4qxrBgdKBqTAILXu6KJaMF3VRNNR2ax4sQ2kJUGuGelB+0+7kwpc+MW+KV
 xbpJpk4n3xDSOdbsPD7kQLyTe/6gbDF0viWDV0ozz5vRg5KCkP3TaIzUUezqAFZK+42uUrse+5C
 63ui9kX7Ql+IeiufjQiibnzy2hJHEWOxsXDliMzepGOfDyFJsuMrqzqw8mw0JNrjLPIhWPy2MmS
 tePyw3lLTY/OsdxGmQ0/g5ctHWLy4TSRjrFW6QcVeQ+FQgyw9gf7Q4ftsfnyVycYybkR/BYae59
 GbiNQb1m73owOROK2mHtysx/11MwOobAwiqzYFO8Kv1g9kwuKXZ0OOI2t1ckAaHh1JhPNLg==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id
 d75a77b69052e-55e46005685mr109442091cf.2.1796638989932; 
 Mon, 07 Dec 2026 02:23:09 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id
 d75a77b69052e-55e46005685mr109441841cf.2.1796638989358; 
 Mon, 07 Dec 2026 02:23:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5536c7e210sm205509466b.73.2026.12.07.02.23.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:23:08 -0800 (PST)
Message-ID: <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:23:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: jens.glathe@oldschoolsolutions.biz,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX3JBmsC2PZCHD
 BTA/Hffe3hzZGtzgY3KDbdwFZmk5H7/eVH/hHoEt0Eo74WbZkEtDO2XXEVpHwr9x4nhqBLAeysi
 Zl7t+lstEH0bqii2+w9fFtMwS5yj8Ck=
X-Proofpoint-GUID: z0kilMErw_EnfnmAcZuXWvhPHe1YJ2v2
X-Proofpoint-ORIG-GUID: z0kilMErw_EnfnmAcZuXWvhPHe1YJ2v2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX0HaYEo2VvyY9
 KWUnxhs+nwJePG+KahtJgwB/RAoUyp157K8lycB9KYABZa0+EUBdNQYqDY3f0RuRL13ta8daxmS
 37985IprciSse8zIinZTITohEHr2wxPr+/EOXZeG+3vbS15LO5BQbBmlFX0su6MfsBsK0iDWdbV
 2KPNORIVvk1QCzpcGzJtaDtAjUl1CPqIprV+MWktJjrGIGPKeDI/6baNpoXos3CQ75BxO8zIjMI
 WnxxD0Bwzvipn44LaoFrm6IRNKr5l2drC45KvyiSVJ2h5aUOiMA1ly5J7Bk73b/jxV/f18/T8Fp
 hywKhqv1Vmd4QqXFmzrpC4qMwUHlci4l6U+r3vlcrbC35WiGK4VG54M/NfcplZfRTWKVWaQPLDv
 gd684Kr0PxKfebqEl/jduOFi60MoVUBH4NY+h3/cCN44dP3bIh8jf0s9/t1phcD+AtF74bNXdOg
 yTizcVkOOkVPbV02gIQ==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16890e cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=gxl3bz0cAAAA:8 a=kH18mjVpHRyMZDmqRbUA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Some eDP panels, e.g. the Samsung ATNA40CT01 OLED on the Lenovo IdeaPad
> Slim 5x, only accept DPCD backlight writes once the source has identified
> itself through DP_SOURCE_OUI. The UEFI GOP writes the Qualcomm OUI
> (8c:fd:f0) on a cold boot, but the panel forgets it when its supply rail
> is switched off, e.g. across s2idle. The panel then ignores the backlight
> brightness writes and stays stuck at maximum brightness after resume.
> 
> Write the OUI for eDP sinks from msm_dp_display_prepare_link(), right
> after the PHY is up and AUX is usable and before link training, which is
> also where the panel has already been prepared by the panel bridge's
> pre_enable and the backlight is not enabled yet. Like i915 does for the
> Intel OUI, read DP_SOURCE_OUI first and only write it if the read failed
> or the value differs, to avoid clearing any sink state by accident.
> 
> Use drm_dp_dpcd_write_data() to check the transfer size as well as the
> return code.
> 
> Root cause found by Stewings, who diffed the panel's DPCD between a cold
> boot and a resume from s2idle [1].
> 
> [1]: https://github.com/jglathe/linux_ms_dev_kit/issues/102
> 
> Assisted-by: Grok Bot

This tag has been deprecated for a while, checkpatch points that out

[...]

> +/**
> + * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
> + * @dp: main display data structure
> + *
> + * Some eDP panels only honour their vendor specific DPCD backlight controls
> + * once the source has identified itself via DP_SOURCE_OUI, and forget the OUI
> + * whenever the panel is power cycled. Write it before the link is brought up,
> + * like i915 does, but leave it alone if the sink already has the value we
> + * want, so that no sink state is cleared by accident.
> + */

I don't think any of these is useful as a comment in practice.. this
function just becomes part of the init sequence and the commit
message carries the backstory

Konrad
