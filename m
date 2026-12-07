Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607F9606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmaMErKP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ErGJcgq7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7CA810E433;
	Mon,  7 Dec 2026 08:40:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1DB610E433
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:40:07 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76jsmk3756895
 for <dri-devel@lists.freedesktop.org>; Mon, 7 Dec 2026 08:40:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=; b=mmaMErKPnGKVWRyR
 uX7tUyObi1hckd+H8gtGOMH9NrLYvKbWxkBSjNAGVLI8yyzEnOzPNFrWO8K9DJB4
 uYQkPGI3A1raWBTmI/Lhk6dwjjRxrYZWHkTJpNJpFr0xt5na9c6RgL9IiQh2Z/SU
 wXmtBggCtpj2aVYBnMJrJYUxHCEcl8+MNvZY5Wte6Pa/3piU6XB/pCEseFzKQQPC
 0ScHQw/FwkqZ5PK5KddTdxPmaa4q2XzYCH7Q17d58MtmdT/5W+qHirLvEY1ZFkTg
 wqRvcyPksAqGz9kj7+6XTOn9JIT9YCu+43pltFserYBktvch/Of81lFF8LLBU+Rv
 Lu3PYQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh6hsv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:40:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8b97460a133so2232667b3a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796632806; x=1797237606;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
 b=ErGJcgq7pC+dxo3kPYPuNt8hihUOgG0HrFTCwTlkgP6vPf6vuNolFd+uieicisml/x
 wkNSn5MUuSJNQP/C4KV0X5uAZcWIJ67Leq8SHklTPYGV5q6hgWeLEr7naH/yQNVcyxIa
 oj8hB5kLWgKdF5xzKAAeZf+CaEqILxhlCf2L/GGR6u9GModK4lv3sX8BuAgYqWrsQ2On
 dB2J1TYv5UGUwydjQbCKvqS9RHINnL9IxxwKnDQPDdfVi4sZcefa6YmENrZfP53vgK4w
 XUsVqcQRq/H485CwdUnPrLdE3Q5iHovD+K6LZgueTe0gnVHNlp87/1OAeHmsgISXjzIy
 1hIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796632806; x=1797237606;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
 b=gZReOxPHyU/dYp2gstbEqSIxK5zY6ArEytOILMRxIUuh7HFemnjA1RSbaTZP1ctmIM
 cdpi7splFu1L621h5SzrTz1BBd9R0BNMFI4V2eF4ZJZVE26ejnu0yUZttiTeLt1zi4q9
 a0P68Q+wB5vExo2X34TjIgQCDfz/qS8MKUlkVgad+zXP+h8qtwSXvi95Xzx+r9uH82Bc
 6nt0WYXQzwtXtLUF5MO1HGYjNWPYd6cSGoKtQhjfb/83iAVZSD6l3iMcfE4AqctOJ5vH
 AYfqetsBDpgTuxDfbSnXyrypAqolvjJgpJEnyT+QZByEayh/3Bze7deGMDMs/4W50TXo
 8n3g==
X-Gm-Message-State: APuU4Z/pptJqVeZCz7fS3uacmxxwHQG3WyXH4Ri1NoQaBzh9NDhbvr4p
 fl0XhSg0Tr1kB9c/rGDil3GAJ4S0QXr/Avp4CrCMCyoD3VSzIQDr2vLroFGu2MjAROLENhxfJqG
 +HtALvQH9LWAZX/SXib9oepGYIvLgfC5ZngpOtJ1eAYoGyLJH9ytxEHIoQNsBsDHKw6wgkzU=
X-Gm-Gg: AZFdTZeix4cyvHbg4lBmLYBOP+ndWo7zxNkzlvkk2rI2Egz1J/Cc35sG6WGTevtVob7
 b0vKMOEneRXDac+O5BkdwLnyza8QeNzSU+35vnE5oqsw4M4Fb4mrePppOZGppHtMXKkNiYYaW4x
 6ZPoYB3ZaeEZMkK40HA46wU2aGuDzbvmlFHL02cIG7+xnH/p5KWmLY+Ct5+R7s1/ZWWMql25EuL
 tUCCj1us6DzrNuDDJLF5XdMOayddPd8XqcIekJlcO6qtjhnYfX69cyY5NugxzkIZLeP5MAVePWg
 /fgLUyRhXMn7Pmm4dyJjFqM5Zd9pBHgPf4VpLs+9aB1dhc+z82drxcpcqZ4LrUaVJ/hL5BxTJZ4
 Ds2tpM4KFCZsqwF+VDIO8q16bYYnt99WSCB6UIjf9bztB8LiJU1V1PkCyLgwjEY1K/Fnc00rggI
 ozTwZmrIdcFZ7H+pIU6IO/vdveCiZyv70vkQ==
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id
 d2e1a72fcca58-8de2e3dc402mr7752601b3a.48.1796632806255; 
 Mon, 07 Dec 2026 00:40:06 -0800 (PST)
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id
 d2e1a72fcca58-8de2e3dc402mr7752573b3a.48.1796632805701; 
 Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th.
 [171.5.52.41]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e1c8744120sm1169647b3a.28.2026.12.07.00.40.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Message-ID: <aac4cd33-3cb7-499f-bf50-1f2f989d48db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:40:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253352@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253352@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX9Jwo8+jjP92c
 F79ECYp8SKnGjuN1rYXnKSYJOWY/+nE/7pdHERHL5jcBSfCilAwaNug3MnjTbcv5M0FUERnpKbU
 Yoy47Kx/SSlxJeIiTL/tiOVFlgJsrS2a+p/5OJwNvNWpKb9FTpk0oaOEbT/QBKl+TnjEE3vZ9hr
 NyX9Lc6rk3ZzBK5aK1Zkt8vYmVE0l8lBjtEZNhU+uNdKyR2AR+bpN7vGB8lBQWJiT7muckpRbYy
 D8DZOSTj7ArK3GuP+2ZAwLFf9LDCaTT1i97X6bfFeZou1tMZd9NmL1DsolvEACfv/NSNcRhbKIj
 vNZXCRDU9Y8cq2FNMs65hOkUd/vgzwKlNzDi7YZWcL3uUqaPhqOQBhs+03Xm9MDOK74tPBKq/xX
 vkD4MZ8n2pdAiBw76IOzKmymHFZhD40xG8gMVm4PPXqKoWAD9DrczcpdJBSYPrBMUnX4hcAvD/l
 xIKoBl0KRDABppTvCvQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b1670e7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bdjvBMNitCbdsxW9qTIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: GqI0_4WxQPaoG8oph8gqxk0VZC57qeg2
X-Proofpoint-GUID: GqI0_4WxQPaoG8oph8gqxk0VZC57qeg2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXz3hYKh01gHbm
 cnGfwGnKJGNR7CVjRg1XEuMPP2/sQPHsmwiE14rPg0sSJrsJK3OEaLdjM2ZBydNI2+ZzwGLfrEz
 oovI7cz7jIuj3cjwFilxeOgTsvtUHG4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024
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

On 07/12/2026 06:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: unbalanced clk and PHY deinit in
>   atomic_post_disable()
> - [Medium] drm/msm/hdmi: incomplete audio teardown and power_off() order
>   on clk error
> - [Medium] drm/msm/hdmi: err_clk_prepare skips audio cleanup and
>   busy-waits 20ms
> - [Medium] drm/msm/hdmi: unlocked PHY/clk setup and error path race with
>   HPD
> --
> 
> commit 86892c34f188ad6af13ebd5d7874064d19bec8f3
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Split PHY init from power up
> 
> This commit separates runtime PM power-on from extp_clk preparation in
> the MSM HDMI bridge driver and adds init/deinit callbacks to struct
> hdmi_phy_cfg so PHY initialization can run before configuring pixel
> clocks.
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 49587927e8a56..760d4721b2015 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
>>  
>>  	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
>>  
>> -	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>> +	msm_hdmi_phy_init(phy, hdmi->pixclock);
>> +	/*
>> +	 * Re-parent clocks and set rates once phy is properly initialized.
>> +	 * OTOH, TX DATA on the phy should not be enabled before clocks are
>> +	 * configured.
>> +	 */
>> +	if (msm_hdmi_clk_prepare(bridge))
>> +		goto err_clk_prepare;
> 
> [Severity: Medium]
> Can msm_hdmi_phy_init() and msm_hdmi_clk_prepare() race with
> msm_hdmi_hpd_enable() now that they run outside hdmi->state_mutex?
> 
> Previously, clk_set_rate() and clk_prepare_enable() on hdmi->extp_clk
> ran inside msm_hdmi_power_on() under hdmi->state_mutex.  In a
> nonblocking atomic modeset commit, msm_hdmi_bridge_atomic_pre_enable()
> executes in commit_work without modeset locks, while
> drm_helper_probe_single_connector_modes() -> msm_hdmi_hpd_enable() can
> run concurrently:

Well, same was before - powerup() was called outside of lock, after
turning on the clocks, thus the exact same scenario could happen.

Logic is, I presume, that HPD should not come before power up. Same
here. No changes. I will re-order the code to match old style...

> 
> CPU0                                    CPU1
> msm_hdmi_bridge_atomic_pre_enable()
>   mutex_lock(&hdmi->state_mutex)
>   hdmi->power_on = true
>   mutex_unlock(&hdmi->state_mutex)
>   msm_hdmi_phy_init(phy, ...)
>                                         msm_hdmi_hpd_enable()
>                                           mutex_lock(&hdmi->state_mutex)
>   msm_hdmi_clk_prepare(bridge)
>                                           msm_hdmi_phy_reset(hdmi)
>                                             <-- PHY/PLL reset mid-setup
> 
> Because msm_hdmi_hpd_enable() asserts the PHY and PLL software reset for
> 100 ms, this can corrupt PHY/PLL configuration during bring-up.
> 
> Similarly, if msm_hdmi_hpd_disable() runs in this unlocked window before
> msm_hdmi_clk_prepare() fails, it observes hdmi->power_on == true and
> leaves REG_HDMI_CTRL enabled; err_clk_prepare then clears hdmi->power_on
> and drops runtime PM without calling msm_hdmi_set_mode(hdmi,
> hdmi->hpd_enabled), leaving REG_HDMI_CTRL enabled.
> 
>> +	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>>  	msm_hdmi_set_mode(hdmi, true);
>>  
>>  	if (hdmi->hdcp_ctrl)
>>  		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
>> +
>> +	return;
>> +
>> +err_clk_prepare:
>> +	msm_hdmi_phy_deinit(phy);
>> +	mutex_lock(&hdmi->state_mutex);
>> +
>> +	if (hdmi->power_on) {
>> +		power_off(bridge);
>> +		hdmi->power_on = false;
>> +		msm_hdmi_phy_resource_disable(phy);
>> +	}
>> +	mutex_unlock(&hdmi->state_mutex);
>>  }
> 
> [Severity: Medium]
> Does err_clk_prepare leave HDMI audio enabled and call power_off()
> before clearing hdmi->power_on?
> 
> msm_hdmi_audio_update(hdmi) was already called earlier while
> hdmi->power_on was true, enabling the audio engine and audio FIFO
> interrupts.  Clearing hdmi->power_on = false here without calling
> msm_hdmi_audio_update(hdmi) also causes the subsequent
> msm_hdmi_bridge_atomic_post_disable() to skip audio teardown.
> 
> Calling power_off(bridge) before setting hdmi->power_on = false also
> leaves hdmi->power_on true while runtime PM is dropped, letting
> concurrent ALSA callbacks access powered-off registers.  Clearing
> hdmi->power_on and calling msm_hdmi_audio_update(hdmi) before
> power_off(bridge) would match msm_hdmi_bridge_atomic_post_disable()
> after 0499f0576e44 ("drm/msm/hdmi_bridge: Correct poweroff/audio cleanup
> order in post_disable").
> 
> [Severity: Medium]
> Is calling power_off(bridge) here necessary when neither
> msm_hdmi_phy_powerup() nor msm_hdmi_set_mode(hdmi, true) has run?
> 
> power_off() executes a 20 ms mdelay(16 + 4) busy-wait intended to wait
> for a final vblank before calling pm_runtime_put().  Before this patch,
> an extp_clk enable failure called pm_runtime_put() directly without
> busy-waiting under hdmi->state_mutex or enabling HDMI audio.

ack

> 
> [ ... ]
> 
>> @@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
>>  	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
>>  
>>  	msm_hdmi_phy_powerdown(phy);
>> +	msm_hdmi_clk_unprepare(bridge);
>> +	msm_hdmi_phy_deinit(phy);
>>  
>>  	if (hdmi->power_on) {
>>  		hdmi->power_on = false;
> 
> [Severity: Medium]
> Can msm_hdmi_clk_unprepare() and msm_hdmi_phy_deinit() run unbalanced
> here when msm_hdmi_bridge_atomic_pre_enable() failed earlier?
> 
> Since atomic_pre_enable returns void, DRM core still calls
> msm_hdmi_bridge_atomic_post_disable() on teardown even if
> msm_hdmi_bridge_atomic_pre_enable() aborted in
> msm_hdmi_phy_resource_enable(), msm_hdmi_power_on(), or
> msm_hdmi_clk_prepare().  In those cases hdmi->power_on is false,
> hdmi->extp_clk was never enabled, and PHY resources are already disabled
> (with err_clk_prepare having already called msm_hdmi_phy_deinit()).
> 
> Running these calls outside if (hdmi->power_on) underflows
> hdmi->extp_clk with clk_disable_unprepare() warnings and invokes
> msm_hdmi_phy_deinit() on an unpowered PHY.  Moving
> msm_hdmi_phy_powerdown(), msm_hdmi_clk_unprepare(), and
> msm_hdmi_phy_deinit() inside if (hdmi->power_on) would keep teardown
> balanced.

pre-existing issue, actually

> 


Best regards,
Krzysztof
