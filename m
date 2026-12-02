Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17FC606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjDhE/zH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28BAC11205E;
	Wed,  2 Dec 2026 09:56:38 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 560AA11205D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:56:32 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-384d59d1ee1so1597973eec.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 01:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205391; x=1796810191; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=94HNsxao765YlKxdyt+hwTtQtJFuEIKsZjyFKzyqEqs=;
 b=FjDhE/zH90iBWs+VQj51HTrEXaz9dKA+Ft8DJfOTMTmoHOydr4EoJGvr3YepwlXTK5
 SMHxRZUAmx6e9EtPQ+K8wTzNa+NwwAusDFM7lJUPygx68quiG8bXrk1J6iKsi/EYYMDa
 aDarMkMtpMknRs3YDXhIPO8fBHHFpYVF9Kvmh0z2Zt2CED3BQbSllIkASo0VaHS5z6Yf
 eg87T9B791B6TGuHjuP100Tn1qvXGnOeHckHgf2BYsDecWf+BHx32o8fqIQI4PkO8nOj
 uSVG5hLUWb3oZYXOdyC6EwDJlN2RR8mYSxSKWVuK65GkMvMy2ai63LLG3yNASKn+LmFR
 KLqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205391; x=1796810191;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=94HNsxao765YlKxdyt+hwTtQtJFuEIKsZjyFKzyqEqs=;
 b=nj8a0Y1N/gp7pY6HsjRyTD5v/JmSiFSyAvUOINGMl1mvwyH05Na3qqIqkwcZjnVB1r
 DX+yk8OrUHdtf41B0cE5LCD7WLEqxDtuVxNlC84qdG3YOTNpp8+kR5Jl3acjN77NTHhc
 lGr7v7IO/VS6bUu0za+6NORl1tUO+JT5ABMeeVVBUX8PntZfuZPUpUrtDoQe+gd2Prmd
 E5wZPS7x32/b0B3TSdnjn4bVh+2YkKWwt+UK1tpbtqy8r2gTd3NNS8m38HsuBybuJtZw
 qb9NfGBD0pgGp43d+U/ZKcMkEe+sKwW71XxY4XhbN7iPOZuAWEFYQE+Qams0LekpO51u
 Q57g==
X-Gm-Message-State: APuU4Z8dahWncEyRY8Kfw+cg29RlVCDhRSu549iJQ2IUi5QfxY39/OEq
 C0L+A/1Tw28mUL7k7UJGn2odNnc/5PEU/v9nLGtS9vOZhNpd5mO+SQt/
X-Gm-Gg: AZFdTZeWwuxfmOQF+4f60zGie2Ti13ZG9g1ADhu0JBowxxKFsao2BOZIe2zZ5DUgk1b
 HgcsCl6xBjokEebMxXBM8Ry7itZ09SYATm0s34HXweQJv/N9KEbCtJ4+WSSzzPPK+fXyRa4/CmX
 kIu99JiIFhopKtj0BoKUVzZ+ZCEaJrbeZVJYphVFnFWw6D6pbTXpV7dpB7gNMUu5ILyx3xb18n4
 jZGoo1z8xAqiMqvPss4nPIoJNubYAqn3lfw4xUiLF7oa0GDdevkEzlhmEyr6vq1wGXiQZiWKiC9
 /3csDUU7uZhxOphu7lzKDpcsVYZ5OvQ1k+Ia9QncyMpud85ZNTOwreFJ5zK5gFm7cia9eighYmQ
 lPEPC5pEyW4cX9RhZiGgrVB1lqUrhZLwkrUAsL27xxi+xB1PwSftEBtfMa83FQ6sHdBM85uD1Nb
 TSBLRWEgJ0QgPHIidc4/huATkO8KEaGMTNCTLqSdpaq5H8UVXM8akqoR73wADjM5Qji9t2U3jHl
 Cja4miBHjoS3a4QnT0jIFL3QiR2I/LJ+u/picTRR8bjJMz+EKHgaTA5sLRZ7XcL9dAQ2cAif6up
 UfZJtTZQeUU4jSbpegN8CDaxofSYoQwWracta2lGQ3AjTkrUTOZcWxt4tjcvbfHbR31gNQ==
X-Received: by 2002:a05:693c:26cb:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-3856e748babmr59947242eec.2.1796205391416; 
 Wed, 02 Dec 2026 01:56:31 -0800 (PST)
Received: from [192.168.1.206]
 (2607-8700-5500-a805-0000-0000-0000-0002.16clouds.com.
 [2607:8700:5500:a805::2]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c0c1dsm130803813eec.21.2026.12.02.01.56.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 01:56:30 -0800 (PST)
Message-ID: <c15ccd98-78b1-4bf3-a9e9-f8bd00935088@gmail.com>
Date: Wed, 2 Dec 2026 17:56:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Frank Zhang <rmxpzlb@gmail.com>
Subject: Re: [PATCH v7] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 hjc@rock-chips.com, heiko@sntech.de, andyshrk@163.com,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, royalnet026@gmail.com, me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261112101155.47777-1-rmxpzlb@gmail.com>
 <93924e13-117a-4ba9-b243-42ae79e86c1d@collabora.com>
Content-Language: en-US
In-Reply-To: <93924e13-117a-4ba9-b243-42ae79e86c1d@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,
Thanks for your comments.

On 12/1/26 10:17, Cristian Ciocaltea wrote:
> Hi Frank,
> 
> On 11/12/26 12:11 PM, Frank Zhang wrote:
>> The following panic was observed during system reboot, it can also be
>> triggered by the following sequences:
>>
>> - Disable the HDMI drm display, open and close the HDMI PCM device.
>> - Enable the HDMI drm display and start audio stream on the HDMI PCM
>>    device, then switch the HDMI drm display to disable, stop and close
>>    audio stream.
> 
> [...]
> 
>> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
>> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
>> @@ -76,6 +76,8 @@ struct dw_hdmi_qp {
>>   	struct {
>>   		const struct dw_hdmi_qp_phy_ops *ops;
>>   		void *data;
>> +		struct mutex lock;
>> +		bool enabled;
>>   	} phy;
> 
> I agree the audio callbacks need to be serialized against the atomic
> enable/disable paths, but I don't think we need a new mutex, nor a new flag.
> struct dw_hdmi_qp already provides hdmi->mutex (currently guards curr_conn), and
> could be extended to also guard tmds_char_rate.
> 
> The thing is that tmds_char_rate should act as an indicator for the PHY being up
> in HDMI mode, which is the only case where audio matters (in DVI mode the DRM
> audio helpers bail out early anyway).
> 
> Hence, I'd suggest something like this (untested):
> 
> - in dw_hdmi_qp_bridge_atomic_enable()
> 
>      hdmi->phy.ops->init(hdmi, hdmi->phy.data);
>      [...]
>      drm_connector_get(connector);
> 
>      scoped_guard(mutex, &hdmi->mutex) {
>          hdmi->curr_conn = connector;
>          hdmi->tmds_char_rate = op_mode ? 0 : conn_state->hdmi.tmds_char_rate;
>      }
>      [...]
>      drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
> 
> - in dw_hdmi_qp_bridge_atomic_disable()
> 
>      scoped_guard(mutex, &hdmi->mutex) {
>              if (hdmi->curr_conn) {
>                      drm_connector_put(hdmi->curr_conn);
>                      hdmi->curr_conn = NULL;
>              }
>              hdmi->tmds_char_rate = 0;
>      }
>      [...]
>      hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
> 
> - in audio/infoframe callbacks simply check tmds_char_rate with hdmi->mutex held
>    around the register accesses.
> 

Reusing `tmds_char_rate` as phy indicator is reasonable, I will remove 
`phy.enabled` in the next version.

Regarding `hdmi->mutex`, this mutex is not only used in atomic 
enable/disable, but also used in dw_hdmi_qp_hpd_notify(). Although the 
lock scope is very small, it still introduces lock condition for audio 
callbacks, or am I missing something?

To keep the lock scope cleaner, we can use a dedicated mutex (e.g., 
`hdmi->audio_mutex`) for tmds_char_rate. Does this sound reasonable to you?

>>   	unsigned long ref_clk_rate;
>> @@ -262,6 +264,10 @@ static int dw_hdmi_qp_audio_enable(struct drm_bridge *bridge,
>>   {
>>   	struct dw_hdmi_qp *hdmi = dw_hdmi_qp_from_bridge(bridge);
>>   
>> +	guard(mutex)(&hdmi->phy.lock);
>> +	if (!hdmi->phy.enabled)
>> +		return -EOPNOTSUPP;
> 
> This is a functional change, as opening the PCM device now fails while the
> display is disabled.  Commit 247695b19afc ("drm/bridge: dw-hdmi-qp: Return
> -EOPNOTSUPP in HDMI audio functions") should already handle this, so please
> rebase.
> 

This commit(247695b19afc) is on branch: drm-misc-next, right? I will 
rebase onto this branch in the next version.

>> +
>>   	if (hdmi->tmds_char_rate)
>>   		dw_hdmi_qp_mod(hdmi, 0, AVP_DATAPATH_PACKET_AUDIO_SWDISABLE, GLOBAL_SWDISABLE);
>>   
>> @@ -275,13 +281,23 @@ static int dw_hdmi_qp_audio_prepare(struct drm_bridge *bridge,
>>   {
>>   	struct dw_hdmi_qp *hdmi = dw_hdmi_qp_from_bridge(bridge);
>>   	bool ref2stream = false;
>> +	int ret = 0;
>> +
>> +	mutex_lock(&hdmi->phy.lock);
>> +	if (!hdmi->phy.enabled) {
>> +		ret = -EOPNOTSUPP;
>> +		goto err_res;
>> +	}
>>   
>> -	if (!hdmi->tmds_char_rate)
>> -		return -ENODEV;
>> +	if (!hdmi->tmds_char_rate) {
>> +		ret = -ENODEV;
>> +		goto err_res;
>> +	}
>>   
>>   	if (fmt->bit_clk_provider | fmt->frame_clk_provider) {
>>   		dev_err(hdmi->dev, "unsupported clock settings\n");
>> -		return -EINVAL;
>> +		ret = -EINVAL;
>> +		goto err_res;
>>   	}
>>   
>>   	if (fmt->bit_fmt == SNDRV_PCM_FORMAT_IEC958_SUBFRAME_LE)
>> @@ -290,9 +306,13 @@ static int dw_hdmi_qp_audio_prepare(struct drm_bridge *bridge,
>>   	dw_hdmi_qp_set_audio_interface(hdmi, fmt, hparms);
>>   	dw_hdmi_qp_set_sample_rate(hdmi, hdmi->tmds_char_rate, hparms->sample_rate);
>>   	dw_hdmi_qp_set_channel_status(hdmi, hparms->iec.status, ref2stream);
>> -	drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector, &hparms->cea);
>> +	mutex_unlock(&hdmi->phy.lock);
>>   
>> -	return 0;
>> +	return drm_atomic_helper_connector_hdmi_update_audio_infoframe(connector, &hparms->cea);
>> +
>> +err_res:
>> +	mutex_unlock(&hdmi->phy.lock);
>> +	return ret;
>>   }
>>   
>>   static void dw_hdmi_qp_audio_disable_regs(struct dw_hdmi_qp *hdmi)
>> @@ -321,6 +341,10 @@ static void dw_hdmi_qp_audio_disable(struct drm_bridge *bridge,
>>   
>>   	drm_atomic_helper_connector_hdmi_clear_audio_infoframe(connector);
>>   
>> +	guard(mutex)(&hdmi->phy.lock);
>> +	if (!hdmi->phy.enabled)
>> +		return;
>> +
>>   	if (hdmi->tmds_char_rate)
>>   		dw_hdmi_qp_audio_disable_regs(hdmi);
>>   }
>> @@ -551,6 +575,7 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
>>   	if (WARN_ON(!conn_state))
>>   		return;
>>   
>> +	mutex_lock(&hdmi->phy.lock);
> 
> This is not quite right as it keeps the lock held across
> drm_connector_hdmi_enable_scrambling() - which involves SCDC I2C transfers - and
> PHY init.  Similarly, atomic_disable() holds it across
> drm_connector_hdmi_disable_scrambling(), which may call
> cancel_delayed_work_sync().  Only the state update needs to happen under the
> lock.
> 

Thanks for the suggestion, I will reduce lock scope in the next version.

>>   	if (connector->display_info.is_hdmi) {
>>   		op_mode = 0;
>>   		hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;
>> @@ -572,10 +597,25 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
>>   	scoped_guard(mutex, &hdmi->mutex)
>>   		hdmi->curr_conn = connector;
>>   
>> -	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
>> +	ret = hdmi->phy.ops->init(hdmi, hdmi->phy.data);
>> +	if (unlikely(ret)) {
> 
> This is unrelated to the audio issue, and also incomplete, as scrambling and the
> SCDC monitoring work are left enabled on the failure path.
> 

Indeed this unlikely failure isn't critical, we can remove the change 
until the PHY driver actually has failures to handle.

>> +		dev_err(hdmi->dev, "failed to initialize PHY: %d\n", ret);
>> +		scoped_guard(mutex, &hdmi->mutex) {
>> +			drm_connector_put(hdmi->curr_conn);
>> +			hdmi->curr_conn = NULL;
>> +		}
>> +
>> +		hdmi->phy.enabled = false;
>> +		hdmi->tmds_char_rate = 0;
>> +
>> +		mutex_unlock(&hdmi->phy.lock);
>> +		return;
>> +	}
>> +	hdmi->phy.enabled = true;
>>   
>>   	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
>>   	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);
>> +	mutex_unlock(&hdmi->phy.lock);
>>   
>>   	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
>>   }
>> @@ -593,12 +633,14 @@ static void dw_hdmi_qp_bridge_atomic_disable(struct drm_bridge *bridge,
>>   		}
>>   	}
>>   
>> +	guard(mutex)(&hdmi->phy.lock);
>>   	hdmi->tmds_char_rate = 0;
>>   
>>   	connector = drm_atomic_get_old_connector_for_encoder(state, bridge->encoder);
>>   	drm_connector_hdmi_disable_scrambling(connector);
>>   
>>   	hdmi->phy.ops->disable(hdmi, hdmi->phy.data);
>> +	hdmi->phy.enabled = false;
>>   }
>>   
>>   static enum drm_connector_status
>> @@ -689,10 +731,8 @@ static int dw_hdmi_qp_bridge_clear_spd_infoframe(struct drm_bridge *bridge)
>>   	return 0;
>>   }
>>   
>> -static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
>> +static int dw_hdmi_qp_clear_audio_infoframe_regs(struct dw_hdmi_qp *hdmi)
>>   {
>> -	struct dw_hdmi_qp *hdmi = bridge->driver_private;
>> -
>>   	dw_hdmi_qp_mod(hdmi, 0,
>>   		       PKTSCHED_ACR_TX_EN |
>>   		       PKTSCHED_AUDS_TX_EN |
>> @@ -702,6 +742,17 @@ static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
>>   	return 0;
>>   }
>>   
>> +static int dw_hdmi_qp_bridge_clear_audio_infoframe(struct drm_bridge *bridge)
>> +{
>> +	struct dw_hdmi_qp *hdmi = bridge->driver_private;
>> +
>> +	guard(mutex)(&hdmi->phy.lock);
>> +	if (!hdmi->phy.enabled)
>> +		return 0;
>> +
>> +	return dw_hdmi_qp_clear_audio_infoframe_regs(hdmi);
>> +}
>> +
>>   static void dw_hdmi_qp_write_pkt(struct dw_hdmi_qp *hdmi, const u8 *buffer,
>>   				 size_t start, size_t len, unsigned int reg)
>>   {
>> @@ -796,7 +847,11 @@ static int dw_hdmi_qp_bridge_write_audio_infoframe(struct drm_bridge *bridge,
>>   {
>>   	struct dw_hdmi_qp *hdmi = bridge->driver_private;
>>   
>> -	dw_hdmi_qp_bridge_clear_audio_infoframe(bridge);
>> +	guard(mutex)(&hdmi->phy.lock);
>> +	if (!hdmi->phy.enabled)
>> +		return -EOPNOTSUPP;
>> +
>> +	dw_hdmi_qp_clear_audio_infoframe_regs(hdmi);
>>   
>>   	/*
>>   	 * AUDI_CONTENTS0: { RSV, HB2, HB1, RSV }
>> @@ -1129,6 +1184,8 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct platform_device *pdev,
>>   
>>   	hdmi->phy.ops = plat_data->phy_ops;
>>   	hdmi->phy.data = plat_data->phy_data;
>> +	hdmi->phy.enabled = false;
> 
> The explicit false assignment is redundant, as the struct is zero-allocated.
> 
>> +	mutex_init(&hdmi->phy.lock);
> 
> Please use devm_mutex_init() and check its return value, if we really need a new
> mutex here.
> 
> Cristian
Thanks for the suggestion, I will modify it if the decision is adding a 
new mutex in the next version.

Best regards,
Frank Zhang

