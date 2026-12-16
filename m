Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31361606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=iR5Kt5He
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E26EE10E8B8;
	Wed, 16 Dec 2026 09:10:28 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10D8310E8B8;
 Wed, 16 Dec 2026 09:10:22 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jq7RS5qxszMlL9;
 Wed, 16 Dec 2026 10:10:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797412217;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jVjdFS6TUx5/pv8vhW/yYlyApjWELwDLOnJalHcPZs0=;
 b=iR5Kt5HeFwLFOlUwvG1T3ZWESCUWtetwm8yhhNUwxNMJNEJAT8fdQhXkxxTr1MYhMPpW02
 icXp6D7EtCxUOgvBHrYApw2qdbv+Ift2NFF2ujR/wJJ0TfFpmGNsietAtwiFMcIjIhegQZ
 JKXWrdEQTeoPidRr5PPqKKuOB3Zjpa1eJ5Ji2Q9jtZcCLi93DaJ+6d27uRttmdIOVARH4B
 dqARbLXMevMLkSLWbfU8dvWvgSC2tuCpgegdlVGgiW7VmVf4Bi2PZG+zU7jOp1d7QQn8IL
 tnl8CItmJN/JvPLUZ8NbfsQcGfzCEUWRO5Smlnvg55sDbpaOSQWj8tseV9a68w==
Message-ID: <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
Date: Wed, 16 Dec 2026 10:10:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
To: Maxime Ripard <mripard@kernel.org>, andre@nadox.se
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
From: =?UTF-8?Q?Michel_D=C3=A4nzer?= <michel.daenzer@mailbox.org>
Content-Language: en-CA
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: fc6105b1925962b4a7c
X-MBO-RS-META: hdbsuatyeedi8eie7cqodub3pauoyigm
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 17:54, Maxime Ripard wrote:
> On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
>> From: André Jerleke <andre@nadox.se>
>>
>> If "max bpc" changes, connectors_changed gets set, and that always
>> causes a full modeset. i915 and amdgpu compare the old and the new state
>> and skip modesets that aren't needed, but they only clear mode_changed,
>> so it doesn't help in this case.
> 
> Then it might be what we need to fix.
> 
>> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
>> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
>> the output stays the same. Still, the panel turns off for about a
>> second, right before the login screen shows up.
>>
>> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
>> already does if the output bpc changes.
> 
> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.

If max_bpc is larger than the current output_bpc both before and after the commit, as in the scenario described in the patch, can the max_bpc value change itself actually affect anything?

If not, setting connectors_changed = true only if either the old or new max_bpc value is <= output_bpc could be a potential solution.


-- 
Earthling Michel Dänzer       \        GNOME / Xwayland / Mesa developer
https://redhat.com             \               Libre software enthusiast
