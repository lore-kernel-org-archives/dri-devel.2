Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EC6606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=Q17rabpj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE28710E07F;
	Sun, 13 Dec 2026 17:26:01 +0000 (UTC)
X-Greylist: delayed 422 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 17:25:54 UTC
Received: from 15.545.mail-out.ovh.net (15.545.mail-out.ovh.net
 [178.33.255.148])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA59310E6E8
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 17:25:54 +0000 (UTC)
Received: from ex.mail.ovh.net (unknown [10.111.174.249])
 by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jnVQd1VxNz9sP3;
 Sun, 13 Dec 2026 17:18:49 +0000 (UTC)
Message-ID: <8aa64fd8-a045-40ec-9666-045cfab49107@aliel.fr>
Date: Sun, 13 Dec 2026 18:18:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate
 and determine_rate support
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>,
 <robh@kernel.org>, <conor+dt@kernel.org>, <neil.armstrong@linaro.org>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
 <sashiko-outbox-266016@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-266016@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CAS1.indiv.local (172.16.1.1) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797182328; h=from:to:subject:date;
 bh=B3DVe4ufZ4kAcOMVGNQqjf0CtnuenZmperDURwPhG0Y=;
 b=Q17rabpjCLQQ3AYPndAzpZC7TyhKt48ZeEfi0nG6DWhPDzsS1bsjc9jhUbwQ+92a3qtATXMu2ZWRn68LlpkJhCxtcsC3VsAblgQ5CMEIzP4Tk5XYeqkDGGnkSLNgeUUp1EQNADsCdJovHsMx1kKSxXy3aMaNi+a7I56LLImBXyh8G8VxKcu9Wx0ScPPuiw8y0RCeq9mANsjSwqEdLQ87NhQvP4AKfoNbClhcyRx56/1SJwWc9XorsYW0kuUWj6JJAGcvHaKeM4/4cULsOwFSYTxZGRK7nrfPrUYSk4xgGGWO0OENz5LMBWjngN6GHYhYCU0TGGJAcsTXlNlHxma92Q==
x-ovh-tracer-id: 15238210815680253347
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGb4UtpDKFOUERE0fiKXaojZi6l925u2Etn/YSdbQOeIeRB8uERGjFPN7NMDwVeZDSyjr6RjnzQ0/FdUWdojxjFwsh0YPNNaTovX/wcu4ntxU+VWZzFmSpJtMSNovIKVKMw0XR/aih9yrIQ1NlcFUpJf6wz1syKhQyFiI8OOQy2BHfYzytjMyUJZ9KdlKKBrklMukg6WrMonyyzXqD/P34FoQimgXZjjg0Vj7pvlRh8wwYfgX6XomVm25I3vHlojzM1asZGZCgb7kVCYYML37GtyhJnM6fS5t1gTm/fch6q8f9NUUJAlMMdyhFl7tfPJJJrF5k9d/rl+lywbcEtu77YWXZRG5rQB7juulOpcKEJK+2G9Osxo0Vnemuf3BkXZsj62PTnaqCzEZ7gegEDxctubtimMUWBz8TZ09uqJElwoenNjMItRxGsPoyWkMcJBhXB7c0Gp5xDoD9A9GSZgj6pa44owRe49E3b/rJkw1hGFHtB+XrolFkS3zuy1CEsycjkiaGHAs+JtR0OKV7QsQfreY70tv/xbu8r5l++zYXuU1e3U7zPs94mESGuFMkqJqxYTY4CfWs8sT75cVWM2OakI6IqzEJKnlP6fjQtDKWkVd1oRiHUwWTc+8IwWsI0CPYjTPIbstNKxt1gCKIIi8OMOECuwHTcOHEK9vGzt5vC7w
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

On 12/12/26 22:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] clk: meson: vid_pll_div recalc_rate() and determine/set
>   rounding mismatch
> - [Medium] clk: meson: vid-pll-div: ignore min_rate and max_rate in
>   determine_rate()
> - [Medium] clk: meson: vid-pll-div: ungated shift-register reset in
>   set_rate()
> - [Low] clk: meson: vid-pll-div: reject diff == ULONG_MAX in
>   determine_rate()
> --
> 
> commit e8cf5291654bc3a78164b1b213f140c213f121c3
> Author: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> clk: meson: vid-pll-div: add set_rate and determine_rate support
> 
> This commit adds a preset parameter to struct meson_vid_pll_div_data and
> implements determine_rate() and set_rate() callbacks for the Amlogic video
> PLL divider, exporting them as meson_vid_pll_div_ops.
> 
>> diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
>> index 2a3cdbe6d86a8..0cf1657dd0935 100644
>> --- a/drivers/clk/meson/vid-pll-div.c
>> +++ b/drivers/clk/meson/vid-pll-div.c
> 
> [ ... ]
> 
>> +static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
>> +				      unsigned long parent_rate)
>> +{
> 
> [ ... ]
> 
>> +	/* Clear sel, preset, val */
>> +	meson_parm_write(clk->map, &pll_div->sel, 0);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 0);
>> +	meson_parm_write(clk->map, &pll_div->val, 0);
>> +
>> +	/* Setup sel, then val under preset */
>> +	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 1);
>> +	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
>> +	if (MESON_PARM_APPLICABLE(&pll_div->preset))
>> +		meson_parm_write(clk->map, &pll_div->preset, 0);
> 
> [Severity: Medium]
> Could reprogramming sel, preset, and val here glitch or stall an active
> video clock?
> 
> Clearing val to 0 and asserting preset=1 holds the shift register in
> load state while VID_PLL_EN (bit 19) is owned by the separate downstream
> vid_pll gate clock.  On a live rate change or initial modeset after
> bootloader setup, this can disturb downstream VCLK/HDMI logic.
> 
> For comparison, drivers/gpu/drm/meson/meson_vclk.c:meson_vid_pll_set()
> disables VID_PLL_EN before clearing these fields and re-enables it only
> after preset returns to 0.
> 

The divider does not own VID_PLL_EN, which is controlled by the
downstream vid_pll gate. The sel/preset/val sequence is the same as the
one used by meson_vid_pll_set() in meson_vclk.c, minus the VID_PLL_EN
toggling, which is left to the vid_pll gate clock.

In the DRM driver, meson_vclk_disable() releases the clocks on
atomic_disable, so the vid_pll gate is off when set_rate() is called on
a mode change or DPMS cycle. Only the first modeset after the
bootloader can reach set_rate() with VID_PLL_EN still set (vid_pll
keep CLK_IGNORE_UNUSED during the migration). This was tested on
Khadas VIM1 (GXL) with the bootloader display enabled, with no visible
glitch.

-- 
Best regards,
Ronald
