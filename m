Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1477606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=iud1djhQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E123D10FFB7;
	Wed,  2 Dec 2026 09:30:26 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2476E10E3A2
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:27 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso10491271f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130745; x=1796735545; darn=lists.freedesktop.org;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
 b=iud1djhQ2d3j/o8FKI4MDqoVslRm14u6vJ+5bsjk+pmBz7/tocTVFN1wZUHxd+OaGF
 NKr8laYpBFu9rY9DZIWhnDuXnNKAxIjVGJJ/I48np/MO98dWCq1Mu9zJjhSXM8sUoJKP
 M2tgsaSxOid0eF6K5nsvK4AfSErMvRxND2dow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130745; x=1796735545;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
 b=XypPq7cOODT3OhpiKvwKuGZi0Y18FkSZB/xG+eIGmN8n8pSt5Zagpia+9DgoXhWQLM
 rKyV5rqpo9Wnnb95d9JCKILANwd8mT0/1F/Ojlgl5d2KwZv+TiahRdEdcZU6nYT6mxnz
 /za3ENoNNAmIaa0BaUX5c8n6GbNpWB14y2cNYzxsYRZfuZlSFuGOhsSTip/fr0339/XR
 AxFmM8F4t4i9RfAoKT7Gx2n44jbUEsmi1F6o0S6KsmIjmKh49xC1PvVSfDmwJhRPdiEb
 dvna5MqW9mMVt7rbBkkm4y2C4/gUvDP8fNOvnAroZWDBEIXh/d4UZKDw4JEhqRnfBwIY
 80pA==
X-Forwarded-Encrypted: i=1;
 AL+hErF9/WPUyN/WDUWnWxBJgGEs2a83dfpMJzwF9x2/HFhPtaArnASa3z68W5SoEkuvwjW+dmOUSZctrSw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ZzHJw7WZt9kWRa0Blq+ijSbXBBGaM6g5TsmHr9I/7j5NS9HkA
 dMTz6or+eITUTfHwzPCj+BHKB5dp0Wh+K8Q7p73yneKs66LSVN4RjXyZZFs2+41PcEp9p+nj/tU
 UXR52kjoOYuZwrlVwm+idiFwloqpx0tSOJgM7W2b25FGRNRohFfGnyRdrBrij0vk=
X-Gm-Gg: AZFdTZc7Fw2+P1/K7UubRyGTJD8hTcm+kMIaTcG6Gmx9pfpY5cIqY+XKmWYHymGNGJR
 vVelDvD6mVTvLkFK1rzGMyw/PiYsidUHwG+akIRO6R9pudFtn5+JRKt3guNWVR+b52mqIIs5xG9
 w5yx20weJ8wmG25AjM/47oIbASCGhP3XGPixMrdo5qZnv7wBERirKHvB4GOpNMTVrVXU78NviZx
 6zm5q19URP7AqYaRE/gxxPPyadft1Mj86Mk0J5Zoa6A/Ni41cX18deYUnxrQLX0jkTgIq3OlhSs
 GCCPj+SjVjY1TUDqIZ6AFtXO+3H8ZzaDZPFprEL/av7VsuqIX6zckyQm3LoAJAV1IkCqMcBvVmb
 rn/nDP0oqjHmyAqJ3cmhJJwXMjJta02nEuroI8ZCSNrNIqoEPV1nFaiVOGl70DAyjaXg0GG/w/T
 rnefXAsarUmRvDNQwa3aBikyvRl+9/RBU2dvfgoBOyDTW9vCnMMYSEeUBu0Qb2mnbK67EFD+bBt
 pwgk1HDEA2G4pEsyjK2svJN+/IpmxmAKqEMRKFc0KsqvB4bOMDwLbrcP5KDU8KGbm0EzqUIqQkC
 tLJw4kEmbj/Ld8Gwd3Bv2/Irzn26w0Qv0qeuSJ8X34HgxH6jfxEc2JAnKUUcRA==
X-Received: by 2002:adf:e014:0:10b0:4a6:b87:d799 with SMTP id
 ffacd0b85a97d-4abb400bb42mr53075997f8f.17.1796130745367; 
 Tue, 01 Dec 2026 05:12:25 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:25 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>,
 stable@vger.kernel.org,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/6] ASoC: codecs: pm4125: add compander channels to the RX
 channel table
Date: Tue,  1 Dec 2026 14:12:05 +0100
Message-ID: <20261201131212.161224-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Riccardo Mereu <r.mereu@arduino.cc>

The HPHL_COMP and HPHR_COMP switches pass PM4125_COMP_L and
PM4125_COMP_R as channel index to pm4125_connect_port(), but
pm4125_sdw_rx_ch_info[] only has entries for PM4125_HPH_L and
PM4125_HPH_R. The lookup reads past the end of the table and the port
number it returns is used, minus one, to index sdw_priv->port_config[].
That writes outside the array, onto the fields around it, including
the sruntime pointer just before it.

On the Arduino UNO Q this crashes in two ways: when alsactl restores
the compander switches at boot,

  Unable to handle kernel write to read-only memory at virtual address ffff0000c7e3a0e0
  pc : pm4125_connect_port.isra.0+0x2c/0x78 [snd_soc_pm4125]
  lr : pm4125_set_compander+0x84/0xa0 [snd_soc_pm4125]

and on the next hw_free after a compander switch changed the stream
pointer:

  Unable to handle kernel paging request at virtual address ffffffffffffffe0
  pc : sdw_slave_port_free+0x48/0x110 [soundwire_bus]
  lr : sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
  Call trace:
   sdw_slave_port_free+0x48/0x110 [soundwire_bus] (P)
   sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
   pm4125_codec_free+0x2c/0x40 [snd_soc_pm4125]
   snd_soc_dai_hw_free+0x54/0x68 [snd_soc_core]

The driver already defines PM4125_COMP_PORT. Add the two compander
channels on it to the RX table, as wcd937x does.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/codecs/pm4125-sdw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/pm4125-sdw.c b/sound/soc/codecs/pm4125-sdw.c
index c279bf0a88b1..06d51b185e6a 100644
--- a/sound/soc/codecs/pm4125-sdw.c
+++ b/sound/soc/codecs/pm4125-sdw.c
@@ -23,6 +23,8 @@
 static struct wcd_sdw_ch_info pm4125_sdw_rx_ch_info[] = {
 	WCD_SDW_CH(PM4125_HPH_L, PM4125_HPH_PORT, BIT(0)),
 	WCD_SDW_CH(PM4125_HPH_R, PM4125_HPH_PORT, BIT(1)),
+	WCD_SDW_CH(PM4125_COMP_L, PM4125_COMP_PORT, BIT(0)),
+	WCD_SDW_CH(PM4125_COMP_R, PM4125_COMP_PORT, BIT(1)),
 };
 
 static struct wcd_sdw_ch_info pm4125_sdw_tx_ch_info[] = {
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
