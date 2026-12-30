Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C770606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 01:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CBDPDkia
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B605910E27E;
	Wed, 30 Dec 2026 01:59:53 +0000 (UTC)
X-Greylist: delayed 1802 seconds by postgrey-1.36 at gabe;
 Wed, 30 Dec 2026 01:59:47 UTC
Received: from out-228.mta0.migadu.com (out-228.mta0.migadu.com
 [91.218.175.228])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24FF710E27E
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:59:46 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=dmK76GIOwM1rOFrfkU4Ivuh3e6wKbZ4oSaKlqF9PTkM=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798595985; v=1; x=1799200785;
 b=CBDPDkiasFZv55dg/xwYjQdDbp586IiqWosDpxvGZc30cqO5OgjXPRhM7jW6klKdgQnzJIOf
 393Fd1l2++B6pYWyCv4BTxHffSbG6geJQxQrvbc08tNAcS04MBAn4+BvNbvSpPYfbhU3/qDmAMP
 pjy+gBy7dNoTdWpXWH5SNLiI=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 43df5f95b5129f23;
 Wed, 30 Dec 2026 01:23:38 +0000
X-Mizu-Trace-ID: 43df5f95b5129f23
X-Migadu-Flow: FLOW_OUT
Message-ID: <88380a3d-2b95-48a8-adf7-71c8f6aca269@linux.dev>
Date: Wed, 30 Dec 2026 09:23:24 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/12] clk: sophgo: sg2042-clkgen: Handle
 divider_get_val() errors
To: jian.hu@amlogic.com, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, =?UTF-8?Q?Andreas_F=C3=A4rber?=
 <afaerber@suse.de>, Manivannan Sadhasivam <mani@kernel.org>,
 Biju Das <biju.das.jz@bp.renesas.com>, Zhangfei Gao
 <zhangfei.gao@linaro.org>, Haojian Zhuang <haojian.zhuang@linaro.org>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bintian Wang <bintian.wang@huawei.com>,
 Michael Turquette <mturquette@linaro.org>, Jacky Huang
 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Vladimir Zapolskiy <vz@mleia.com>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 Michael Turquette <mturquette@baylibre.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
 Inochi Amaoto <inochiama@gmail.com>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>,
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>,
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
From: Chen Wang <chen.wang@linux.dev>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/29/2026 7:44 PM, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. sg2042_clk_divider_set_rate()
> stores the result in a u32 and writes it shifted into the divider
> register without checking for an error, so an invalid rate corrupts the
> register instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

Reviewed-by: Chen Wang <chen.wang@linux.dev>

Nice catch, thanks.

Chen

> ---
>   drivers/clk/sophgo/clk-sg2042-clkgen.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> index 9725ac4e050a..1fa8afa710df 100644
> --- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
> +++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
> @@ -205,10 +205,13 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
>   {
>   	struct sg2042_divider_clock *divider = to_sg2042_clk_divider(hw);
>   	unsigned long flags = 0;
> -	u32 val, val2, value;
> +	u32 val, val2;
> +	int value;
>   
>   	value = divider_get_val(rate, parent_rate, NULL,
>   				divider->width, divider->div_flags);
> +	if (value < 0)
> +		return value;
>   
>   	if (divider->lock)
>   		spin_lock_irqsave(divider->lock, flags);
> @@ -233,7 +236,7 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
>   		val = readl(divider->reg);
>   		val &= ~(clk_div_mask(divider->width) << divider->shift);
>   	}
> -	val |= value << divider->shift;
> +	val |= (u32)value << divider->shift;
>   	val |= BIT(SHIFT_DIV_FACTOR_SEL);
>   	writel(val, divider->reg);
>   	val2 = val;
>
