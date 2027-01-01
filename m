Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6C8606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGAPw2Ri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FC9B10E4AD;
	Fri,  1 Jan 2027 12:33:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A1B110E4AD;
 Fri,  1 Jan 2027 12:33:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8E43360242;
 Fri,  1 Jan 2027 12:33:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C08A1F000CA;
 Fri,  1 Jan 2027 12:33:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798806800;
 bh=jk0xhNYnpGPLaTiZNts9THFTiAhArtGkrvLKeb9g7bM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=eGAPw2RihwgHgRKgIW2FKzdN13T11B6JEVQaPJzLDfSnHA2Lc39HxcQdha3kyW96U
 s/LXsZc8dba1RH+CVu95jsZQVv/cJD93HYofZdQPhbkpnfYEbUZTmnpnj1RmJDHWpK
 kW+fEPWWrCDpL1SeCnbfa6lGwwIfm4BVTEPNCu3ks1RJHHXQ1vg6SC1JqwIDXT/LO6
 VhEjVFetJ/817C6QH/ggnR/7+ngrTtmOzvSZrUk172NGYb/SoXSPziegW89zLUMkZ+
 q//66GTKq9sTG639UrpNn2c4RvGSe4ydUT85SYp8k0KT+TSadF8hpIeTKrIeRITTUS
 sYmRDHCHNbgEg==
Message-ID: <5c2f8a7a-7095-4934-b5d1-0efc61e52474@kernel.org>
Date: Fri, 1 Jan 2027 13:33:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/dsi: Use owned panel/backlight GPIOs in VLV MIPI
 sequences
To: Michael Anderson <mwwa919@gmail.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, intel-gfx@lists.freedesktop.org,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, brgl@kernel.org
References: <20261018-vlv-dsi-owned-gpios-v1-1-3ca18bcda670@gmail.com>
 <atYPlC-f2AQEjYWS@intel.com>
 <CAL-Wm=OR8FRGC6Vv-5+4u6aUrnPH=jP8RfSOqKXjvwhEyXWREA@mail.gmail.com>
 <CAL-Wm=Oe8WjkpjsET0z6Zw1egRAue73piKoDjm_go+2f8hxamA@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAL-Wm=Oe8WjkpjsET0z6Zw1egRAue73piKoDjm_go+2f8hxamA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 1-Jan-27 11:10, Michael Anderson wrote:
> Hi Ville, all,
> 
> I hope everyone had a joyous holiday season. The open question was
> whether to skip
> requesting the panel/backlight GPIOs when the VBT sequences drive
> them, keyed on the GPIO numbers the sequences actually use. On this
> tablet that is pin 10 only.
> 
> If that approach sounds right, I'm happy to write it up as v2 and
> test it on the WT8-B. The VBT and logs are in
> https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17402

Sorry for being slow to respond.

Yes skipping "requesting the panel/backlight GPIOs when the VBT
sequences drive them" sounds like the correct fix to me.

Let me also answer a question from further down the thread:

>>> Hans, do you still have these funky VLV DSI machines around, and if so
>>> can you check whether they would need this kind of hybrid approach?

Yes I still have quite a few of these tablets. But I don't have a VBT
database of them. And powering them all up one by one is quite a bit
of work...

For v2 I would prefer for the patch to only skip the GPIOs which are
actually used in the VBT sequences and keep the manual control of
the other GPIOs to keep the change of regressions as small as possible.

Regards,

Hans



> On Mon, Oct 19, 2026 at 7:21 PM Michael Anderson <mwwa919@gmail.com> wrote:
>>
>> On Mon, Oct 19, 2026 at 03:39:48PM +0300, Ville Syrjälä wrote:
>>> Please file a bug
>>> https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items and
>>> attach a copy of /sys/kernel/debug/dri/0/i915_vbt there so that
>>> we can all see what it looks like.
>>
>> Done: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17402
>> with the VBT dump (raw and decoded), i915_display_info and a full
>> drm.debug=0xe dmesg from the unpatched driver.
>>
>>> I think what we should do is stop using .gpio_panel and/or
>>> .gpio_backlight when the VBT expects to control them via the
>>> sequences.
>>
>> One wrinkle with keying it on which sequences exist: on this tablet the
>> reset sequences drive pin 10, the one i915 owns as "backlight", and the
>> VBT has no BACKLIGHT_ON/OFF sequences at all:
>>
>>   DISPLAY_OFF:     GPIO 10 -> 0
>>   ASSERT_RESET:    GPIO 10 -> 0
>>   DEASSERT_RESET:  GPIO 10 -> 1, 0, 1
>>   (GPIO 11 is never used)
>>
>> So with your sketch want_panel_gpio would go false (freeing pin 11,
>> which the VBT doesn't touch) but want_backlight_gpio would stay true and
>> pin 10 would still be busy. Would it make sense to scan the sequences for
>> the GPIO numbers they actually use, and skip requesting pin 10 and/or 11
>> when a sequence references it?
>>
>>> The big question here is whether we need to keep some kind of
>>> hybrid approach where one pin is controlled by the sequence and
>>> the other explicitly by the driver.
>>
>> This machine looks like that case: pin 10 is driven by the VBT, pin 11
>> only by the driver. I don't know whether the panel actually needs pin 11
>> driven; the GOP leaves it high. I can test a build that leaves pin 11
>> alone if that helps.
>>
>> Bart pointed out that a timed pulse like DEASSERT_RESET is beyond what
>> reset-gpio or gpio-shared-proxy can do, so not requesting the pins the
>> VBT drives looks like the simpler fix to me. If you agree I'll do a v2
>> along those lines and test it here.
>>
>> Thanks,
>> Mike
>>
>> On Mon, Oct 19, 2026 at 8:39 AM Ville Syrjälä
>> <ville.syrjala@linux.intel.com> wrote:
>>>
>>> On Sun, Oct 18, 2026 at 04:12:40PM -0400, Mike Anderson via B4 Relay wrote:
>>>> From: Mike Anderson <mwwa919@gmail.com>
>>>>
>>>> On VLV with PPS_BLC_SOC, intel_dsi_vbt_gpio_init() requests the
>>>> backlight and panel enable GPIOs (INT33FC:01 pins 10 and 11) for i915
>>>> itself. Since commit 8241b55f1ded ("drm/i915/dsi: Replace poking of VLV
>>>> GPIOs behind the driver's back") the GPIO elements of the VBT MIPI
>>>> sequences also request their pin through gpiolib, so when a sequence
>>>> toggles one of these two pins the request fails and the toggle is
>>>> dropped:
>>>>
>>>>   i915 0000:00:02.0: [drm] *ERROR* GPIO index 10 request failed (-EBUSY)
>>>>
>>>> Before that commit the pad registers were written directly, so the
>>>> sequences could still drive the pins i915 owned.
>>>>
>>>> The Toshiba Encore 2 WT8-B (Bay Trail, DSI panel) uses pin 10 as the
>>>> panel reset line: MIPI_SEQ_ASSERT_RESET drives it low and
>>>> MIPI_SEQ_DEASSERT_RESET pulses it high-low-high. With every toggle
>>>> failing, the panel is never reset after i915 sends MIPI_SEQ_DISPLAY_OFF
>>>> during takeover and stays black, even though the backlight PWM and both
>>>> enable GPIOs read back as on. The tablet only has a usable display
>>>> with nomodeset.
>>>>
>>>> When a VLV MIPI sequence targets pin 10 or 11 and i915 holds the
>>>> corresponding descriptor, set it through that descriptor instead of
>>>> requesting the pin a second time.
>>>>
>>>> Fixes: 8241b55f1ded ("drm/i915/dsi: Replace poking of VLV GPIOs behind the driver's back")
>>>> Cc: stable@vger.kernel.org
>>>> Assisted-by: LLM sparse
>>>> Signed-off-by: Mike Anderson <mwwa919@gmail.com>
>>>> ---
>>>> This patch was developed with an AI coding assistant (Claude Code,
>>>> Claude Opus 5.5): it ran the debugging session on the tablet (drm.debug
>>>> log, gpio/pwm debugfs), traced the -EBUSY to 8241b55f1ded, and wrote the
>>>> change and the changelog; I reviewed it and tested it on the hardware.
>>>>
>>>> Testing, Toshiba Encore 2 WT8-B (Atom Z3735F, BIOS 2.10, VBT MIPI
>>>> sequence block v2, PPS_BLC_SOC):
>>>> - Arch Linux v7.2.11-arch1 with this patch backported (applies as is):
>>>>   the panel lights up at i915 takeover and the Xorg login screen shows;
>>>>   no "GPIO index ... request failed" errors; gpio-10/11 stay owned as
>>>>   "backlight"/"panel". Unpatched v7.2.11 and v6.18.57 give a black
>>>>   panel with five -EBUSY errors during boot.
>>>> - drm-intel-next: built intel_dsi_vbt.o for i915 (=m and =y) and for
>>>>   xe (=m) with W=1 and sparse (C=2, sparse v0.6.5-rc1): no new
>>>>   warnings.
>>>>
>>>> Not tested: other VLV machines with PPS_BLC_SOC. Their behaviour only
>>>> changes when their VBT sequences touch pin 10 or 11, which currently
>>>> fails with -EBUSY anyway.
>>>> ---
>>>>  drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 32 +++++++++++++++++++++++-----
>>>>  1 file changed, 27 insertions(+), 5 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
>>>> index fe12041e9..85d1cdc6e 100644
>>>> --- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
>>>> +++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
>>>> @@ -54,6 +54,10 @@
>>>>  #define MIPI_VIRTUAL_CHANNEL_SHIFT   1
>>>>  #define MIPI_PORT_SHIFT                      3
>>>>
>>>> +/* VLV NC pins of the backlight and panel enable GPIOs, see soc_panel_gpio_table */
>>>> +#define VLV_GPIO_NC_BACKLIGHT                10
>>>> +#define VLV_GPIO_NC_PANEL            11
>>>> +
>>>>  struct i2c_adapter_lookup {
>>>>       u16 target_addr;
>>>>       struct intel_dsi *intel_dsi;
>>>> @@ -247,10 +251,12 @@ static void soc_opaque_gpio_set_value(struct intel_connector *connector,
>>>>       kfree(lookup);
>>>>  }
>>>>
>>>> -static void vlv_gpio_set_value(struct intel_connector *connector,
>>>> +static void vlv_gpio_set_value(struct intel_dsi *intel_dsi,
>>>>                              u8 gpio_source, u8 gpio_index, bool value)
>>>>  {
>>>> -     struct intel_display *display = to_intel_display(connector);
>>>> +     struct intel_display *display = to_intel_display(&intel_dsi->base);
>>>> +     struct intel_connector *connector = intel_dsi->attached_connector;
>>>> +     struct gpio_desc *gpio_desc = NULL;
>>>>
>>>>       /* XXX: this assumes vlv_gpio_table only has NC GPIOs. */
>>>>       if (connector->panel.vbt.dsi.seq_version < 3) {
>>>> @@ -265,6 +271,22 @@ static void vlv_gpio_set_value(struct intel_connector *connector,
>>>>               }
>>>>       }
>>>>
>>>> +     /*
>>>> +      * With PPS_BLC_SOC, intel_dsi_vbt_gpio_init() already owns these pins,
>>>> +      * so requesting them again fails with -EBUSY. Some VBTs still toggle
>>>> +      * them in their MIPI sequences, e.g. as the panel reset line, so drive
>>>> +      * them through the descriptors we hold.
>>>> +      */
>>>> +     if (gpio_index == VLV_GPIO_NC_BACKLIGHT)
>>>> +             gpio_desc = intel_dsi->gpio_backlight;
>>>> +     else if (gpio_index == VLV_GPIO_NC_PANEL)
>>>> +             gpio_desc = intel_dsi->gpio_panel;
>>>
>>> Please file a bug
>>> https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items and
>>> attach a copy of /sys/kernel/debug/dri/0/i915_vbt there so that
>>> we can all see what it looks like.
>>>
>>> I think what we should do is stop using .gpio_panel and/or
>>> .gpio_backlight when the VBT expects to control them via the
>>> sequences.
>>>
>>> The big question here is whether we need to keep some kind of
>>> hybrid approach where one pin is controlled by the sequence and
>>> the other explicitly by the driver.
>>>
>>> For example https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/14605
>>> has a VBT where the reset pin is controlled by the VBT but there is no
>>> backlight stuff whatsoever in there. Well, unless some of those DCS
>>> commands has something to do with the backlight, but IIRC DCS has no
>>> standard stuff for backlight so it would all be panel specific. So
>>> it's not clear if a backlight GPIO pin is needed at all there, of if
>>> the DCS and/or the PWM alone is sufficient.
>>>
>>> Hans, do you still have these funky VLV DSI machines around, and if so
>>> can you check whether they would need this kind of hybrid approach?
>>> Sadly all I have is old stuff that doesn't use the VBT sequences at
>>> all.
>>>
>>> If we do need the hybrid approach then it could perhaps look something like this:
>>> --- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
>>> +++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
>>> @@ -917,8 +917,14 @@ void intel_dsi_vbt_gpio_init(struct intel_dsi *intel_dsi, bool panel_is_on)
>>>
>>>         if (display->platform.valleyview && mipi_config->pwm_blc == PPS_BLC_SOC) {
>>>                 gpiod_lookup_table = &soc_panel_gpio_table;
>>> -               want_panel_gpio = true;
>>> -               want_backlight_gpio = true;
>>> +
>>> +               if (!connector->panel.vbt.dsi.sequence[MIPI_SEQ_ASSERT_RESET] &&
>>> +                   !connector->panel.vbt.dsi.sequence[MIPI_SEQ_DEASSERT_RESET])
>>> +                       want_panel_gpio = true;
>>> +
>>> +               if (!connector->panel.vbt.dsi.sequence[MIPI_SEQ_BACKLIGHT_OFF] &&
>>> +                   !connector->panel.vbt.dsi.sequence[MIPI_SEQ_BACKLIGHT_ON])
>>> +                       want_backlight_gpio = true;
>>>
>>>                 /* Ensure PWM0 pin is muxed as PWM instead of GPIO */
>>>                 ret = pinctrl_register_mappings(soc_pwm_pinctrl_map,
>>>
>>>> +
>>>> +     if (gpio_desc && connector->panel.vbt.dsi.config->pwm_blc == PPS_BLC_SOC) {
>>>> +             gpiod_set_value_cansleep(gpio_desc, value);
>>>> +             return;
>>>> +     }
>>>> +
>>>>       soc_opaque_gpio_set_value(connector, gpio_index,
>>>>                                 "INT33FC:01", "Panel N", gpio_index, value);
>>>>  }
>>>> @@ -430,7 +452,7 @@ static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
>>>>       else if (DISPLAY_VER(display) >= 9)
>>>>               bxt_gpio_set_value(connector, gpio_index, value);
>>>>       else if (display->platform.valleyview)
>>>> -             vlv_gpio_set_value(connector, gpio_source, gpio_number, value);
>>>> +             vlv_gpio_set_value(intel_dsi, gpio_source, gpio_number, value);
>>>>       else if (display->platform.cherryview)
>>>>               chv_gpio_set_value(connector, gpio_source, gpio_number, value);
>>>>
>>>> @@ -886,8 +908,8 @@ static struct gpiod_lookup_table pmic_panel_gpio_table = {
>>>>  static struct gpiod_lookup_table soc_panel_gpio_table = {
>>>>       .dev_id = "0000:00:02.0",
>>>>       .table = {
>>>> -             GPIO_LOOKUP("INT33FC:01", 10, "backlight", GPIO_ACTIVE_HIGH),
>>>> -             GPIO_LOOKUP("INT33FC:01", 11, "panel", GPIO_ACTIVE_HIGH),
>>>> +             GPIO_LOOKUP("INT33FC:01", VLV_GPIO_NC_BACKLIGHT, "backlight", GPIO_ACTIVE_HIGH),
>>>> +             GPIO_LOOKUP("INT33FC:01", VLV_GPIO_NC_PANEL, "panel", GPIO_ACTIVE_HIGH),
>>>>               { }
>>>>       },
>>>>  };
>>>>
>>>> ---
>>>> base-commit: 0507cc5a476af0b6d037b19248bdd20dbe27487d
>>>> change-id: 20261018-vlv-dsi-owned-gpios-cd127ba137e7
>>>>
>>>> Best regards,
>>>> --
>>>> Mike Anderson <mwwa919@gmail.com>
>>>>
>>>
>>> --
>>> Ville Syrjälä
>>> Intel
>>
>>
>>
>> --
>> Michael Anderson
> 
> 
> 
> --
> Michael Anderson

