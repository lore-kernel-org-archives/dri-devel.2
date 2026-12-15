Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F37B606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=JlTsgeiv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B36110E1E9;
	Tue, 15 Dec 2026 03:05:38 +0000 (UTC)
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7783010E343
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru; 
 s=dkim;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
 Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yL9o1JgELhwsV5fFpFJA6rluA7rPQPJycHnhfXyEfsQ=; b=JlTsgeivdFkt/C4udDPb9ngTx7
 Lb4hfK7kmBxh9+Rkrw6ZLgHAQnYPj9/K/Ne0Zhli0zV7HdTNmDKBf1zmJsPsdmqRIdHzwy4aXIUs6
 9lpZJiMJcsvi3jzeTIle/WlGE5BOhIjSwquqW0w9ksJuNcKSVh9A90beDaTCZ6Xvg+oU=;
Received: by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls
 TLS_AES_128_GCM_SHA256 (envelope-from <alexeymin@minlexx.ru>)
 id 1xdIqw-0000000GOA0-2fig; Tue, 15 Dec 2026 06:05:23 +0300
Message-ID: <6da489e6-76fd-4910-8f88-94f5e313a029@minlexx.ru>
Date: Tue, 15 Dec 2026 06:05:21 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for
 Lenovo S5 Pro
To: David Heidelberg <david@ixit.cz>, Andrey Derkach <gabin278@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261214143351.94173-1-gabin278@gmail.com>
 <20261214143351.94173-3-gabin278@gmail.com>
 <1c716f5d-68c2-456a-b791-7437f498362f@ixit.cz>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <1c716f5d-68c2-456a-b791-7437f498362f@ixit.cz>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 03:48, David Heidelberg wrote:
> On 14/12/2026 15:33, Andrey Derkach wrote:
>> Add support for the Tianma TL062FVMC32-01, a 1080x2246 video mode panel
>> based on Novatek NT36672A, used in the Lenovo S5 Pro smartphone
>> (lenovo-sprout).
>>
>> The init and power-off sequences and the timings come from the vendor
>> device tree (qcom,mdss_dsi_nt36672a_tianma_fhd_video). It looks like the
>> Poco F1 Tianma panel but uses different values, so it gets its own
>> sequence.
>>
>> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
>> ---
>>   .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
>>   1 file changed, 152 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/ 
>> gpu/drm/panel/panel-novatek-nt36672a.c
>> index a5c1b1b8113b..7550810be019 100644
>> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
>> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
>> @@ -710,6 +710,124 @@ static void txd_x00td_deinit_cmds(struct 
>> mipi_dsi_multi_context *dsi_ctx)
>>       mipi_dsi_msleep(dsi_ctx, 120);
>>   }
>> +static void tianma_sprout_init_cmds(struct mipi_dsi_multi_context 
>> *dsi_ctx)
>> +{
>> +    u8 reg;
>> +
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x22); 
> (dsi_ctx, Manufacture Command Set, CMD2_P2) // Image Enhancement
> 
> Please introduce functions and defines, look at other drivers how they 
> do and use datasheet which explains these.
> 
> David
> 
> [...]
> 
>> +    for (reg = 0xe5; reg <= 0xf6; reg++)
>> +        mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, reg, 0x40);
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
> 
> (dsi_ctx, Manufacture Command Set, User Command Set (CMD1)) // Basic 
> Display Control Setting
> 
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
>> +    mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 
>> 0x81);
> [...]

Hi David,
explaining all these "magical" sequences is on my TODO list for the
future, but that's next year's problem. Need to wait until the dust
settles a bit, otherwise it will be in state of eternal conflict with
the changes like this...

--
Regards,
Alexey Minnekhanov
