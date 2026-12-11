Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47CA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JfsH1nMs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36A2F10E4A7;
	Fri, 11 Dec 2026 15:05:12 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23BD410E991
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:05:06 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so2794045e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797001504; x=1797606304; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
 b=JfsH1nMsPR221ijqrhHnEbl3xwlUIdolc4ehtMgKnkwzk5GtfbA9Kela1r7OyfmbNR
 CN/D63rQ2YV6NoPChhtyGHOrsX01UwNU7UQoIqHm/j0PgER1o4tLJLQF2KzI9pVW4VlT
 +p14ID+mJCeAaJXT3IKARlqC+NEGCaexOnsZ5ADaJX6PaaQiqcAkfgn+Rk7Zf7pbGQS6
 8M4wypoTEWlR1Un1I30QsTMXwhTu37ObJ+UqHdyNcAMoqv3Vv+9Ha0IVzW3kocGUbcqd
 3xqjSEM7bdze8pPRVne/WoTFuP2Zfart7f8UX2pcT1uw83hu7Rku7wtJRVkcxqk6NSfk
 zJXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797001504; x=1797606304;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
 b=HugkDaA4iI0NHiDgA4QhqlgMAlLqJfYRkH3bkfE5aSu6fckiSbuYZTTaX3D4PzeFJ+
 b1ENO15j+MQlwCnnoqOUAvStF2Nfu95NrAf/yCzuBSQJl5ot/v8PN46J+HcUlTP5RM1h
 QHMUwje8hP8/TBsyG/xZjxlEFSx267oJI/C9jYR4xrafp/skod5e8TWmySEE8NPCTL6g
 WmqHbO/jAuMaJlf8Ovc9vGvTVb9s72WhVEPPzRRnzNmxnxzJSRt5TIYDYIOfG71Q8Mpj
 uRu8Y/JPkji8yMWz6k1gvnJ6yy7h50w38zFBjJ9zQpyj2ZctW1q4uzeG/kpohaXqaNKd
 N81w==
X-Forwarded-Encrypted: i=1;
 AL+hErGJISS8Vs/lEy3Na96Rotbqh6Nrwwwh+lHXdRq/qKBAVGGg0DVMZ0cB0NJ62DDYIl/zb0cnCNX8rf0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9XmDAqtHxVIhPGo5tt6DvnxqTiBprjpcVmKEEz1zB6AmVa5tsU
 b1rzzkXmyyaLzh9eLNn1dLAamGmvXxG5U+KNVql/AWAo396XGM1YkKaJSecVL7Ot9RE=
X-Gm-Gg: AZFdTZcCQkyEPnuuny1PkVy3P5Y7lr5T0OfHcJBf8eXdmSWzmCapjXJY1+Fu90wZgAS
 TqZ76M5Svf1ayIYcaLl41XneMKHCEu+hw36cT+RXrss98VWNRfKr24irZxXiqRP1kBwzUZ6n2WS
 K23bhZR/4u161tNJH2ryAwd21HqUzJPm7yb2/XblU7MnnT90pcnCwa+5oRveKXlvigF+TDGi2Ox
 MCdFrXxSTC+RG6z1L14ZsYSPYN00v577VB4146llAV/z/OPrmggyYet6Bh5a/bkOqV5aaEJbNTh
 bHtgJOUNZcXHkSUchyXTaW4qnwyHxxzq9+Aa4iJpEj27fReXc9ayD1aTnR9IULPrnIyGooPR7aA
 Ud+GQZoIBYb5UlcdGIkonkYAv+xXkyp09ZVDnYVBRDPJ65Zm0aVvaWF2i0eXdvgZyxxI333/RXo
 Zqh1Rrunc9/PWLbD1cfPACAL16aVYpb9yTw4ts7ArbV8xeh+aYtVTGuy3NGOvLvrX4RxxzVh71p
 taNQOert8niOf5oNdoR4u9KrfmEvJMI6DRBNvpHylbIjfc7L5/GoCkEH+v0llrL6gxRVHKEcrRg
 l+oOWJuilI7u98sloYhWw7zWsLf/fSv0vlz+4GFBo3FCW/z6o5U/sZmcqVHSRJ1BUotrAPwmXrX
 zUzpkIDdezUZo6hvhNnl6USivedE=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bc27a3fcc4mr55637985e9.30.1797001504130; 
 Fri, 11 Dec 2026 07:05:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2?
 ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4b80e4sm53044615e9.12.2026.12.11.07.05.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 07:05:03 -0800 (PST)
Message-ID: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
Date: Fri, 11 Dec 2026 16:05:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:36, Ulf Hansson wrote:
> On Tue, Dec 1, 2026 at 9:14 PM Ronald Claveau via B4 Relay
> <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>>
>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>
>> When a power domain is found already powered on at probe time (typically
>> the VPU domain left enabled by the bootloader), the driver registers the
>> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
>> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
>> are not touched.
>>
>> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
>> bootloader that enabled the VPU without waking every memory block
>> leaves those memories powered down, and nothing in the genpd framework
>> will wake them since pm_runtime_resume_and_get() is a no-op for an
>> always-on domain.
>>
>> This is a preparatory change: a following patch drops the explicit
>> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
>> power domain to power the HDMITX memory.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> This looks like a standalone improvement for the pmdomain driver that
> I could pick up for v7.5? Please let me know if you want me to queue
> this.

Yes please queue it, and add my:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

> 
> Kind regards
> Uffe
> 
> 
>> ---
>>   drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>>   1 file changed, 14 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> index 338f70d77bf0..b3ae5cd7bea8 100644
>> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_domain *domain)
>>          return 0;
>>   }
>>
>> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
>> +{
>> +       int i;
>> +
>> +       for (i = 0; i < dom->desc.mem_pd_count; i++)
>> +               regmap_update_bits(dom->pwrc->regmap_hhi,
>> +                                  dom->desc.mem_pd[i].reg,
>> +                                  dom->desc.mem_pd[i].mask, 0);
>> +}
>> +
>>   static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>   {
>>          struct meson_ee_pwrc_domain *pwrc_domain =
>>                  container_of(domain, struct meson_ee_pwrc_domain, base);
>> -       int i, ret;
>> +       int ret;
>>
>>          if (pwrc_domain->desc.top_pd)
>>                  regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
>> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>                                     pwrc_domain->desc.top_pd->sleep_mask, 0);
>>          udelay(20);
>>
>> -       for (i = 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
>> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
>> -                                  pwrc_domain->desc.mem_pd[i].reg,
>> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
>> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>>
>>          udelay(20);
>>
>> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_device *pdev,
>>            * prepare/enable counters won't be in sync.
>>            */
>>          if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_powered_off(dom)) {
>> +               meson_ee_pwrc_mem_power_up(dom);
>> +
>>                  ret = clk_bulk_prepare_enable(dom->num_clks, dom->clks);
>>                  if (ret)
>>                          return ret;
>>
>> --
>> 2.56.1
>>
>>

